-- Intro to Programming, Assignment 2, Lilian

-- Question 3: a dictionary as a binary search tree
module BSTMap(Map, empty, null, size, insert, insertWith, lookup, member,
              delete, fromList, toList, lookupLE, rangeList) where

import Prelude hiding (lookup, null)

data Map k v = Tip | Bin (Map k v) k v (Map k v)

-- (a)
empty :: Map k v
empty = Tip

null :: Map k v -> Bool
null Tip = True
null _ = False

size :: Map k v -> Int
size Tip = 0
size (Bin l _ _ r) = size l + 1 + size r

insert :: Ord k => k -> v -> Map k v -> Map k v
insert k v Tip = Bin Tip k v Tip
insert k v (Bin l k' v' r)
    | k < k' = Bin (insert k v l) k' v' r
    | k > k' = Bin l k' v' (insert k v r)
    | otherwise = Bin l k v r

-- (b)
lookup :: Ord k => k -> Map k v -> Maybe v
lookup _ Tip = Nothing
lookup k (Bin l k' v r)
    | k < k' = lookup k l
    | k > k' = lookup k r
    | otherwise = Just v

member :: Ord k => k -> Map k v -> Bool
member k m = case lookup k m of
    Nothing -> False
    Just _ -> True

-- (c) same as insert, except when the key is found
insertWith :: Ord k => (v -> v -> v) -> k -> v -> Map k v -> Map k v
insertWith _ k new Tip = Bin Tip k new Tip
insertWith f k new (Bin l k' old r)
    | k < k' = Bin (insertWith f k new l) k' old r
    | k > k' = Bin l k' old (insertWith f k new r)
    | otherwise = Bin l k (f new old) r

-- (d) as in the lecture: if the node has a left subtree, replace the node by
-- the largest pair of the left subtree, otherwise by its right subtree
delete :: Ord k => k -> Map k v -> Map k v
delete _ Tip = Tip
delete k (Bin l k' v r)
    | k < k' = Bin (delete k l) k' v r
    | k > k' = Bin l k' v (delete k r)
    | null l = r
    | otherwise = Bin l' mk mv r where
        (mk, mv, l') = deleteMax l

deleteMax :: Map k v -> (k, v, Map k v)
deleteMax Tip = error "No maximum in an empty tree!"
deleteMax (Bin l k v Tip) = (k, v, l)
deleteMax (Bin l k v r) = (mk, mv, Bin l k v r') where
        (mk, mv, r') = deleteMax r

-- (e) toList with an accumulator, so every pair gets consed once and there is
-- no ++. Note go m acc = (pairs of m in order) ++ acc.
toList :: Map k v -> [(k, v)]
toList m = go m [] where
        go Tip acc = acc
        go (Bin l k v r) acc = go l ((k, v) : go r acc)

-- Insert from the left, so a later occurrence of a key overwrites an earlier
-- one (foldr insert would insert the last pair first, and then the earlier
-- ones would overwrite it).
fromList :: Ord k => [(k, v)] -> Map k v
fromList l = go l Tip where
        go [] m = m
        go ((k, v):xs) m = go xs (insert k v m)

-- (f) if k' <= k then (k', v) is a candidate, but something in the right
-- subtree might be closer to k, so we look there first. Only one subtree is
-- ever visited, so this is O(h).
lookupLE :: Ord k => k -> Map k v -> Maybe (k, v)
lookupLE _ Tip = Nothing
lookupLE k (Bin l k' v r)
    | k < k' = lookupLE k l
    | k == k' = Just (k', v)
    | otherwise = case lookupLE k r of
        Nothing -> Just (k', v)
        found -> found

-- (g) everything in the left subtree is < k', so it is only worth going left
-- if lo < k', and similarly we only go right if k' < hi. So we only visit the
-- paths to lo and hi (O(h) nodes) and nodes whose key is in the range (r of
-- them, with their Tips), which is O(h + r). The accumulator again avoids ++.
rangeList :: Ord k => k -> k -> Map k v -> [(k, v)]
rangeList lo hi m = go m [] where
        go Tip acc = acc
        go (Bin l k v r) acc = left where
                right = if k < hi then go r acc else acc
                middle = if lo <= k && k <= hi then (k, v) : right else right
                left = if lo < k then go l middle else middle

instance (Show k, Show v) => Show (Map k v) where
    show m = "fromList " ++ show (toList m)
