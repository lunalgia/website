-- Intro to Programming, Assignment 2, Lilian

-- Question 2: a queue built from two stacks

-- Note that every element is pushed onto the back stack once (when it is
-- enqueued), moved over to the front stack at most once (we only move things
-- when the front is empty, and nothing ever goes back), and popped off the
-- front at most once. So each element costs at most four pushes and pops over
-- its whole life, and the rest of every operation (the size, the emptiness
-- checks) is O(1). A single dequeue can still take O(k) steps if it has to
-- move k elements, but those k moves are "paid for" by the k enqueues before
-- it. Thus any n enqueues and dequeues starting from empty do at most 4n
-- pushes and pops plus O(1) other work each, which is O(n) in total.

module StackQueue(Queue, empty, isEmpty, enqueue, dequeue, size, toList) where

import qualified Stack as S

-- Queue front back size. The front stack has the front of the queue on top,
-- the back stack has the rear of the queue on top.
data Queue a = Queue (S.Stack a) (S.Stack a) Int

empty :: Queue a
empty = Queue S.empty S.empty 0

isEmpty :: Queue a -> Bool
isEmpty (Queue _ _ n) = n == 0

enqueue :: a -> Queue a -> Queue a
enqueue x (Queue f b n) = Queue f (S.push x b) (n + 1)

dequeue :: Queue a -> (a, Queue a)
dequeue (Queue f b n)
    | n == 0 = error "Cannot dequeue the empty queue!"
    | S.isEmpty f = dequeue (Queue (moveAll b S.empty) S.empty n)
    | otherwise = (x, Queue f' b (n - 1)) where
        (x, f') = S.pop f

size :: Queue a -> Int
size (Queue _ _ n) = n

toList :: Queue a -> [a]
toList (Queue f b _) = stackToList f ++ stackToList (moveAll b S.empty)

-- Pops everything off the first stack onto the second, which reverses it.
moveAll :: S.Stack a -> S.Stack a -> S.Stack a
moveAll from to
    | S.isEmpty from = to
    | otherwise = moveAll rest (S.push x to) where
        (x, rest) = S.pop from

-- Top to bottom. We can't pattern match on stacks, so we pop.
stackToList :: S.Stack a -> [a]
stackToList st
    | S.isEmpty st = []
    | otherwise = x : stackToList rest where
        (x, rest) = S.pop st
