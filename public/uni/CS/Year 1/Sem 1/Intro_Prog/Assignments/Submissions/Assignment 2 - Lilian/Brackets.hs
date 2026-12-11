-- Intro to Programming, Assignment 2, Lilian

-- Question 5: checking brackets
-- Opening brackets get pushed with their position, a closing bracket pops one
-- off and has to match it, and at the end of the line the stack should be
-- empty. Each character is looked at once and each push/pop is O(1), so a
-- line takes time proportional to its length.

import System.IO
import qualified Stack as S

main :: IO ()
main = go 0 0

-- go good n: good of the n lines so far were balanced
go :: Int -> Int -> IO ()
go good n = do
    eof <- isEOF
    if eof
        then putStrLn (show good ++ " of " ++ show n ++ " lines balanced")
        else do
            line <- getLine
            let result = check line
            putStrLn result
            if result == "ok" then go (good + 1) (n + 1) else go good (n + 1)

check :: String -> String
check line = walk (zip [1..] line) S.empty

walk :: [(Int, Char)] -> S.Stack (Char, Int) -> String
walk [] st
    | S.isEmpty st = "ok"
    | otherwise = "unclosed at " ++ show p where
        ((_, p), _) = S.pop st
walk ((p, c):rest) st
    | isOpening c = walk rest (S.push (c, p) st)
    | isClosing c && S.isEmpty st = "mismatch at " ++ show p
    | isClosing c && matches o c = walk rest st'
    | isClosing c = "mismatch at " ++ show p
    | otherwise = walk rest st where
        ((o, _), st') = S.pop st

isOpening :: Char -> Bool
isOpening c = c `elem` "([{"

isClosing :: Char -> Bool
isClosing c = c `elem` ")]}"

matches :: Char -> Char -> Bool
matches '(' ')' = True
matches '[' ']' = True
matches '{' '}' = True
matches _ _ = False
