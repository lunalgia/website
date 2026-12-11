-- Intro to Programming, Assignment 2, Lilian

-- Question 6: word frequencies

import Data.Char (isAlpha, toLower)
import System.IO
import qualified BSTMap as M

main :: IO ()
main = go M.empty

-- (a) every line's words go into the map as soon as it is read, the line
-- itself is not kept
go :: M.Map String Int -> IO ()
go m = do
    eof <- isEOF
    if eof then report m else do
        line <- getLine
        go (addWords (toWords line) m)

addWords :: [String] -> M.Map String Int -> M.Map String Int
addWords [] m = m
addWords (w:ws) m = addWords ws (M.insertWith (+) w 1 m)

-- Builds the words one letter at a time. cur is the current word, backwards
-- (so adding a letter is O(1)), and a non-letter ends it.
toWords :: String -> [String]
toWords l = split l "" where
        split [] cur = finish cur []
        split (c:cs) cur
            | isAlpha c = split cs (toLower c : cur)
            | otherwise = finish cur (split cs "")
        finish "" rest = rest
        finish cur rest = reverse cur : rest

-- toList is already in alphabetical order, since it is the in-order of a BST.
report :: M.Map String Int -> IO ()
report m = do
    printPairs l
    putStrLn (show (length l) ++ " distinct words, " ++ show (total l) ++ " in total")
    putStrLn ("top:" ++ concatMap (' ' :) (map fst (take 3 (mergeSort l)))) where
        l = M.toList m

printPairs :: [(String, Int)] -> IO ()
printPairs [] = return ()
printPairs ((w, c):rest) = do
    putStrLn (w ++ " " ++ show c)
    printPairs rest

total :: [(String, Int)] -> Int
total [] = 0
total ((_, c):rest) = c + total rest

-- (b) more frequent first, and for equal counts the alphabetically smaller one
before :: (String, Int) -> (String, Int) -> Bool
before (w1, c1) (w2, c2) = c1 > c2 || (c1 == c2 && w1 < w2)

mergeSort :: [(String, Int)] -> [(String, Int)]
mergeSort [] = []
mergeSort [x] = [x]
mergeSort l = merge (mergeSort left) (mergeSort right) where
        (left, right) = splitAt (length l `div` 2) l

merge :: [(String, Int)] -> [(String, Int)] -> [(String, Int)]
merge [] ys = ys
merge xs [] = xs
merge (x:xs) (y:ys)
    | before x y = x : merge xs (y:ys)
    | otherwise = y : merge (x:xs) ys
