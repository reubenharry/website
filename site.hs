--------------------------------------------------------------------------------
{-# LANGUAGE OverloadedStrings #-}

import           Control.Applicative  (empty)
import           Control.Monad        (filterM)
import           Data.Char            (isAlphaNum, isSpace, toLower)
import           Data.List            (groupBy, intercalate, isPrefixOf, sortOn)
import           Data.Maybe           (fromMaybe, listToMaybe, mapMaybe)
import qualified Data.Text            as T
import           Hakyll
import           System.Environment   (getArgs, lookupEnv)
import           System.FilePath      (takeBaseName, (</>))
import           Text.Pandoc.Definition
import           Text.Pandoc.Options
import           Text.Pandoc.Walk      (walk)
import           Text.Read            (readMaybe)

--------------------------------------------------------------------------------

config :: Configuration
config = defaultConfiguration
    { destinationDirectory = "public"
    , previewHost          = "127.0.0.1"
    , previewPort          = 8000
    }

-- watch includes drafts by default. Override with INCLUDE_DRAFTS=0|1.
wantDrafts :: IO Bool
wantDrafts = do
    mEnv <- lookupEnv "INCLUDE_DRAFTS"
    args <- getArgs
    pure $ case fmap (map toLower) mEnv of
        Just "0"     -> False
        Just "false" -> False
        Just "no"    -> False
        Just "1"     -> True
        Just "true"  -> True
        Just "yes"   -> True
        _            -> "watch" `elem` args

main :: IO ()
main = do
    includeDrafts <- wantDrafts
    hakyllWith config (siteRules includeDrafts)

siteRules :: Bool -> Rules ()
siteRules includeDrafts = do
    match "css/*" $ do
        route   idRoute
        compile compressCssCompiler

    match "static/**" $ do
        route   $ customRoute $ dropStatic . toFilePath
        compile copyFileCompiler

    match "templates/*" $ compile templateBodyCompiler

    -- Home
    match "content/_index.md" $ do
        route $ constRoute "index.html"
        compile $ pandocCompiler'
            >>= loadAndApplyTemplate "templates/default.html" homeCtx
            >>= relativizeUrls

    -- Research page
    match "content/research.md" $ do
        route $ customRoute $ \_ -> "research" </> "index.html"
        compile $ pandocCompiler'
            >>= loadAndApplyTemplate "templates/page.html"    defaultContext
            >>= loadAndApplyTemplate "templates/default.html" defaultContext
            >>= relativizeUrls

    -- Blog posts. draft: true keeps a post off the published site, including
    -- series chapters, until that flag is turned off (unless previewing drafts).
    matchMetadata blogPattern (includeMeta includeDrafts) $ do
        route blogRoute
        compile compilePost

    -- Stuff posts (skip section index)
    matchMetadata stuffPattern (includeMeta includeDrafts) $ do
        route stuffRoute
        compile $ pandocCompiler'
            >>= loadAndApplyTemplate "templates/post.html"    postCtx
            >>= loadAndApplyTemplate "templates/default.html" postCtx
            >>= relativizeUrls

    -- Blog index
    create ["blog/index.html"] $ do
        route idRoute
        compile $ do
            posts <- recentFirst
                 =<< filterM (isIncluded includeDrafts)
                 =<< loadAll blogPattern
            seriesItems <- mapM makeItem =<< loadSeriesGroups includeDrafts
            let hasSeries = if null seriesItems
                    then mempty
                    else constField "hasSeries" "yes"
                ctx = listField "posts" postCtx (return posts)
                   <> listField "series" seriesGroupCtx (return seriesItems)
                   <> hasSeries
                   <> constField "title" "Blog"
                   <> defaultContext
            makeItem ""
                >>= loadAndApplyTemplate "templates/list.html"    ctx
                >>= loadAndApplyTemplate "templates/default.html" ctx
                >>= relativizeUrls

    -- Stuff index
    create ["stuff/index.html"] $ do
        route idRoute
        compile $ do
            posts <- recentFirst
                 =<< filterM (isIncluded includeDrafts)
                 =<< loadAll stuffPattern
            let ctx = listField "posts" postCtx (return posts)
                   <> listField "series" seriesGroupCtx (return [])
                   <> constField "title" "Misc"
                   <> defaultContext
            makeItem ""
                >>= loadAndApplyTemplate "templates/list.html"    ctx
                >>= loadAndApplyTemplate "templates/default.html" ctx
                >>= relativizeUrls

    -- Atom feed (published posts only, even when previewing drafts)
    create ["atom.xml"] $ do
        route idRoute
        compile $ do
            posts <- fmap (take 20) . recentFirst
                 =<< filterM (isIncluded False)
                 =<< loadAll blogPattern
            let feedCtx = postCtx <> bodyField "description"
            renderAtom feedConfiguration feedCtx posts

--------------------------------------------------------------------------------
-- Patterns

blogPattern :: Pattern
blogPattern =
    ("content/blog/*.md" .||. "content/blog/*/*.md")
        .&&. complement "content/blog/_index.md"

stuffPattern :: Pattern
stuffPattern = "content/stuff/*.md" .&&. complement "content/stuff/_index.md"

--------------------------------------------------------------------------------
-- Pandoc

pandocCompiler' :: Compiler (Item String)
pandocCompiler' =
    pandocCompilerWithTransform readerOpts writerOpts postTransforms
  where
    readerOpts = defaultHakyllReaderOptions
        { readerExtensions = enableExtension Ext_raw_html
                           $ enableExtension Ext_fenced_code_attributes
                           $ enableExtension Ext_tex_math_dollars
                           $ enableExtension Ext_tex_math_double_backslash
                           $ enableExtension Ext_yaml_metadata_block
                           $ pandocExtensions
        }
    writerOpts = defaultHakyllWriterOptions
        { writerHTMLMathMethod = MathJax ""
        , writerExtensions     = enableExtension Ext_raw_html
                               $ writerExtensions defaultHakyllWriterOptions
        }

postTransforms :: Pandoc -> Pandoc
postTransforms = mermaidTransform . demoEmbedTransform

-- Preserve Mermaid source as raw HTML so Pandoc does not wrap it in <p>
-- or apply smart punctuation (which breaks --> arrows).
mermaidTransform :: Pandoc -> Pandoc
mermaidTransform = walk fixBlock
  where
    fixBlock :: Block -> Block
    fixBlock (CodeBlock (_, classes, _) body)
        | "mermaid" `elem` map T.unpack classes =
            RawBlock (Format "html") $
                "<div class=\"mermaid\">\n" <> body <> "\n</div>"
    fixBlock x = x

-- A ```{.haskell demo=ID} fence is compile input only: replace it with the
-- canvas host (source is not shown; add a plain ```haskell block if you want it).
demoEmbedTransform :: Pandoc -> Pandoc
demoEmbedTransform = walk fixBlock
  where
    fixBlock :: Block -> Block
    fixBlock block@(CodeBlock (divId, classes, attrs) _) =
        case lookup "demo" attrs of
            Just demoId ->
                RawBlock (Format "html") (demoEmbedHtml (T.unpack demoId))
            Nothing
                | "demo" `elem` map T.unpack classes
                , not (T.null divId) ->
                    RawBlock (Format "html") (demoEmbedHtml (T.unpack divId))
                | otherwise -> block
    fixBlock x = x

demoEmbedHtml :: String -> T.Text
demoEmbedHtml demoId = T.pack $ unlines
    [ "<div class=\"rti-demo-block\">"
    , "<iframe class=\"rti-demo-frame\" title=\"Interactive demo\" loading=\"lazy\""
    , "  src=\"/demos/" ++ demoId ++ "/index.html\"></iframe>"
    , "</div>"
    ]
--------------------------------------------------------------------------------
-- Drafts

isDraftMeta :: Metadata -> Bool
isDraftMeta meta =
    case lookupString "draft" meta of
        Just s  -> map toLower s `elem` ["true", "yes", "1"]
        Nothing -> False

includeMeta :: Bool -> Metadata -> Bool
includeMeta includeDrafts meta = includeDrafts || not (isDraftMeta meta)

isIncluded :: Bool -> Item a -> Compiler Bool
isIncluded includeDrafts item = do
    meta <- getMetadata (itemIdentifier item)
    pure (includeMeta includeDrafts meta)

compilePost :: Compiler (Item String)
compilePost =
    pandocCompiler'
        >>= loadAndApplyTemplate "templates/post.html"    postCtx
        >>= loadAndApplyTemplate "templates/default.html" postCtx
        >>= relativizeUrls

--------------------------------------------------------------------------------
-- Routes

dropStatic :: FilePath -> FilePath
dropStatic path
    | "static/" `isPrefixOf` path = drop (length ("static/" :: String)) path
    | otherwise                   = path

blogRoute :: Routes
blogRoute = metadataRoute $ \meta ->
    customRoute $ \ident ->
        let base = takeBaseName (toFilePath ident)
        in "blog" </> postSlug meta base </> "index.html"

stuffRoute :: Routes
stuffRoute = customRoute $ \ident ->
    let base = takeBaseName (toFilePath ident)
    in "stuff" </> base </> "index.html"

postSlug :: Metadata -> String -> String
postSlug meta fallback =
    case lookupString "slug" meta of
        Just s  -> s
        Nothing -> case lookupString "title" meta of
            Just t  -> slugify t
            Nothing -> fallback

slugify :: String -> String
slugify = intercalate "-"
        . filter (not . null)
        . words
        . map toLower
        . filter (\c -> isAlphaNum c || isSpace c || c == '-')

--------------------------------------------------------------------------------
-- Contexts

homeCtx :: Context String
homeCtx =
    constField "title" "Reuben Cohn-Gordon"
    <> defaultContext

postCtx :: Context String
postCtx =
    dateField "date" "%e %B %Y"
    <> seriesFields
    <> defaultContext

--------------------------------------------------------------------------------
-- Series

data SeriesGroup = SeriesGroup
    { sgTitle :: String
    , sgParts :: [Item String]
    }

data Ann = Ann
    { annName  :: String
    , annOrder :: Int
    , annItem  :: Item String
    }

data Sibling = Sibling
    { sibOrder :: Int
    , sibId    :: Identifier
    , sibTitle :: String
    }

readOrder :: Maybe String -> Int
readOrder = maybe maxBound (fromMaybe maxBound . readMaybe)

loadSeriesGroups :: Bool -> Compiler [SeriesGroup]
loadSeriesGroups includeDrafts = do
    posts <- filterM (isIncluded includeDrafts) =<< loadAll blogPattern
    named <- mapM annotate posts
    let members = [ann | Just ann <- named]
        grouped = groupBy onAnn (sortOn annName members)
    pure (mapMaybe toGroup grouped)
  where
    onAnn a b = annName a == annName b
    toGroup grp = case grp of
        first : _ : _ ->
            Just (SeriesGroup (annName first) (map annItem (sortOn annOrder grp)))
        _ -> Nothing

annotate :: Item String -> Compiler (Maybe Ann)
annotate item = do
    meta <- getMetadata (itemIdentifier item)
    pure $ case lookupString "series" meta of
        Just name | not (all isSpace name) ->
            Just (Ann name (readOrder (lookupString "seriesOrder" meta)) item)
        _ -> Nothing

seriesGroupCtx :: Context SeriesGroup
seriesGroupCtx =
    field "title"  (\(Item _ g) -> pure (sgTitle g))
    <> field "anchor" (\(Item _ g) -> pure (slugify (sgTitle g)))
    <> listFieldWith "parts" seriesPartCtx (\(Item _ g) -> pure (sgParts g))

seriesPartCtx :: Context String
seriesPartCtx =
    field "draftLabel" draftLabel
    <> postCtx

draftLabel :: Item a -> Compiler String
draftLabel item = do
    meta <- getMetadata (itemIdentifier item)
    if isDraftMeta meta then pure "draft" else empty

seriesFields :: Context String
seriesFields =
    field "series" (\item -> seriesName item >>= maybe empty pure)
    <> field "seriesOrder" (\item -> lookupItemMeta item "seriesOrder" >>= maybe empty pure)
    <> field "seriesKicker" (\item -> do
            _ <- seriesName item >>= maybe empty pure
            order <- lookupItemMeta item "seriesOrder"
            if order == Just "0" then empty else pure "yes")
    <> field "seriesUrl" (\item -> do
            name <- seriesName item >>= maybe empty pure
            pure ("/blog/#" ++ slugify name))
    <> field "seriesNav" (\item -> do
            (prev, next) <- itemNeighbors item
            case (prev, next) of
                (Nothing, Nothing) -> empty
                _                  -> pure "yes")
    <> field "seriesPrevTitle" (\item -> neighborTitle fst item)
    <> field "seriesPrevUrl" (\item -> neighborUrl fst item)
    <> field "seriesNextTitle" (\item -> neighborTitle snd item)
    <> field "seriesNextUrl" (\item -> neighborUrl snd item)

lookupItemMeta :: Item a -> String -> Compiler (Maybe String)
lookupItemMeta item key = do
    meta <- getMetadata (itemIdentifier item)
    pure (lookupString key meta)

seriesName :: Item a -> Compiler (Maybe String)
seriesName item = do
    m <- lookupItemMeta item "series"
    pure $ case m of
        Just s | not (all isSpace s) -> Just s
        _                            -> Nothing

neighborTitle :: ((Maybe Sibling, Maybe Sibling) -> Maybe Sibling)
              -> Item a -> Compiler String
neighborTitle pick item = do
    sibs <- itemNeighbors item
    case pick sibs of
        Just sib -> pure (sibTitle sib)
        Nothing  -> empty

neighborUrl :: ((Maybe Sibling, Maybe Sibling) -> Maybe Sibling)
            -> Item a -> Compiler String
neighborUrl pick item = do
    sibs <- itemNeighbors item
    case pick sibs of
        Just sib -> urlOf (sibId sib)
        Nothing  -> empty

itemNeighbors :: Item a -> Compiler (Maybe Sibling, Maybe Sibling)
itemNeighbors item = do
    name <- seriesName item
    case name of
        Nothing -> pure (Nothing, Nothing)
        Just n  -> do
            sibs <- seriesSiblings n
            pure (neighbors (itemIdentifier item) sibs)

seriesSiblings :: String -> Compiler [Sibling]
seriesSiblings name = do
    ids <- getMatches blogPattern
    fmap (sortOn sibOrder . concat) $ mapM one ids
  where
    -- Only link to chapters that have a route in this build (drafts are
    -- unmatched when INCLUDE_DRAFTS is off, so they drop out of nav).
    one ident = do
        meta <- getMetadata ident
        mRoute <- getRoute ident
        pure $ case (mRoute, lookupString "series" meta) of
            (Just _, Just n) | n == name ->
                [ Sibling
                    (readOrder (lookupString "seriesOrder" meta))
                    ident
                    (fromMaybe "Untitled" (lookupString "title" meta))
                ]
            _ -> []

neighbors :: Identifier -> [Sibling] -> (Maybe Sibling, Maybe Sibling)
neighbors ident sibs =
    case break ((== ident) . sibId) sibs of
        (before, _ : after) -> (listToMaybe (reverse before), listToMaybe after)
        _                   -> (Nothing, Nothing)

urlOf :: Identifier -> Compiler String
urlOf ident = getRoute ident >>= maybe empty (pure . toUrl)

--------------------------------------------------------------------------------
-- Feed

feedConfiguration :: FeedConfiguration
feedConfiguration = FeedConfiguration
    { feedTitle       = "Reuben Cohn-Gordon"
    , feedDescription = "Writing and notes"
    , feedAuthorName  = "Reuben Cohn-Gordon"
    , feedAuthorEmail = "reubenharry@gmail.com"
    , feedRoot        = "https://reubenharry.github.io"
    }
