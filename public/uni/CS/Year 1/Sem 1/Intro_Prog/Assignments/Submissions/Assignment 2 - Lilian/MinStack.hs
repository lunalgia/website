-- Intro to Programming, Assignment 2, Lilian

-- Question 1: a stack with a minimum
module MinStack(MinStack, empty, isEmpty, push, pop, top, minElem) where

-- Each element is stored together with the minimum of everything at or below
-- it. So the minimum of the whole stack is the one stored with the top, and
-- popping just throws away that pair, the pairs below still have the right
-- minimums for what is left.
data MinStack a = MinStack [(a, a)]

empty :: MinStack a
empty = MinStack []

isEmpty :: MinStack a -> Bool
isEmpty (MinStack l) = null l

push :: Ord a => a -> MinStack a -> MinStack a
push x (MinStack []) = MinStack [(x, x)]
push x (MinStack ((y, m):l)) = MinStack ((x, min x m) : (y, m) : l)

pop :: MinStack a -> (a, MinStack a)
pop (MinStack []) = error "Cannot pop the empty stack!"
pop (MinStack ((x, _):l)) = (x, MinStack l)

top :: MinStack a -> a
top (MinStack []) = error "The empty stack has no top!"
top (MinStack ((x, _):_)) = x

minElem :: MinStack a -> a
minElem (MinStack []) = error "The empty stack has no minimum!"
minElem (MinStack ((_, m):_)) = m

-- Only the elements, top to bottom, the stored minimums are not shown.
instance Show a => Show (MinStack a) where
    show (MinStack l) = show (map fst l)
