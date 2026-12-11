-- Intro to Programming, Assignment 2, Lilian

-- Question 8: guess the number (with the extension)

import System.IO
import System.Random (randomRIO)
import Text.Read (readMaybe)

main :: IO ()
main = play Nothing

-- best is the fewest guesses in a game so far, Nothing before the first game
-- is won.
play :: Maybe Int -> IO ()
play best = do
    secret <- randomRIO (1, 100)
    result <- guess secret 0
    case result of
        Nothing -> finish best
        Just k -> do
            again <- askAgain
            if again then play (better k best) else finish (better k best)

better :: Int -> Maybe Int -> Maybe Int
better k Nothing = Just k
better k (Just b) = Just (min k b)

-- guess secret k: k guesses so far. Returns Nothing if the input runs out
-- before the right guess.
guess :: Int -> Int -> IO (Maybe Int)
guess secret k = do
    putStr "Your guess: "
    hFlush stdout
    eof <- isEOF
    if eof then do
        putStrLn ""
        return Nothing
    else do
        line <- getLine
        case readMaybe line :: Maybe Int of
            Nothing -> guess secret k
            Just g
                | g < secret -> do
                    putStrLn "too low"
                    guess secret (k + 1)
                | g > secret -> do
                    putStrLn "too high"
                    guess secret (k + 1)
                | otherwise -> do
                    putStrLn ("correct, in " ++ show (k + 1) ++ " guesses")
                    return (Just (k + 1))

-- Anything other than y or n asks again, the end of input counts as n.
askAgain :: IO Bool
askAgain = do
    putStr "Play again? (y/n) "
    hFlush stdout
    eof <- isEOF
    if eof then do
        putStrLn ""
        return False
    else do
        line <- getLine
        case words line of
            ["y"] -> return True
            ["n"] -> return False
            _ -> askAgain

finish :: Maybe Int -> IO ()
finish Nothing = return ()
finish (Just b) = putStrLn ("best score: " ++ show b ++ " guesses")
