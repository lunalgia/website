-- Intro to Programming, Assignment 2, Lilian

-- Question 4: running sum, with undo
-- The numbers are kept on a Stack (so that u can take back the latest one)
-- and the sum is a separate argument of go, so s just prints it, O(1).

import System.IO
import Text.Read (readMaybe)
import qualified Stack as S

main :: IO ()
main = go S.empty 0

go :: S.Stack Int -> Int -> IO ()
go st total = do
    eof <- isEOF
    if eof then return () else do
        line <- getLine
        command (words line) line st total

-- words line is [] for a blank line, and ["s"] etc. for the commands (this
-- also ignores spaces around them). Anything else should be a number.
command :: [String] -> String -> S.Stack Int -> Int -> IO ()
command [] _ st total = go st total
command ["s"] _ st total = do
    putStrLn ("sum = " ++ show total)
    go st total
command ["q"] _ _ _ = putStrLn "bye"
command ["u"] _ st total
    | S.isEmpty st = do
        putStrLn "nothing to undo"
        go st total
    | otherwise = do
        putStrLn ("undo " ++ show x)
        go rest (total - x) where
            (x, rest) = S.pop st
command _ line st total = case readMaybe line :: Maybe Int of
    Just n -> do
        print n
        go (S.push n st) (total + n)
    Nothing -> do
        putStrLn "invalid input"
        go st total
