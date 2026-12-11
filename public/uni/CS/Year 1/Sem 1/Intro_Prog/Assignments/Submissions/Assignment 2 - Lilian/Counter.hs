-- Intro to Programming, Assignment 2, Lilian

-- Question 7: a service counter

import System.IO
import qualified StackQueue as Q

main :: IO ()
main = go Q.empty

go :: Q.Queue String -> IO ()
go q = do
    eof <- isEOF
    if eof then closing q else do
        line <- getLine
        command (words line) q

command :: [String] -> Q.Queue String -> IO ()
command ["join", name] q = do
    putStrLn (name ++ " joined, " ++ show (Q.size q') ++ " waiting")
    go q' where
        q' = Q.enqueue name q
command ["serve"] q
    | Q.isEmpty q = do
        putStrLn "no one to serve"
        go q
    | otherwise = do
        putStrLn ("serving " ++ name)
        go q' where
            (name, q') = Q.dequeue q
command ["show"] q
    | Q.isEmpty q = do
        putStrLn "waiting: none"
        go q
    | otherwise = do
        putStrLn ("waiting: " ++ unwords (Q.toList q))
        go q
command ["quit"] q = closing q
command _ q = do
    putStrLn "unknown command"
    go q

-- Both quit and the end of input end up here.
closing :: Q.Queue String -> IO ()
closing q = putStrLn ("closing, " ++ show (Q.size q) ++ " still waiting")
