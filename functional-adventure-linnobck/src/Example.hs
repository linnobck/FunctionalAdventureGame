module Example where

import Data.List()
import System.Random

import Item
import Direction
import Room
import Player

choose :: [a] -> IO a
choose itemlist = (itemlist !!) <$> randomRIO (0, length itemlist - 1)

exampleList :: IO a -> IO Int -> IO [a]
exampleList action size = do
    len <- size
    sequence (replicate len action)

class Example a where
  example :: IO a

instance Example Item where
    example = do
        item <- choose [stove, pot, couch, sandbag, jug, grill, bed, tarragon, beans]
        w <- randomRIO (0, 100)
        return item { weight = w }

instance Example Direction where
    example = choose [N, S, E, W]

exitExample :: IO Exit
exitExample = do
    direction <- example :: IO Direction
    room <- choose roomNames
    return (direction, room)





-- helper function to remove duplicates
deleteDups :: Eq a => [a] -> [a]
deleteDups [] = []
deleteDups (x:xs) = x : deleteDups (filter (/= x) xs)

-- henerate unique items by repeatedly adding until theres enough
uniqueItemHelper :: Int -> IO [String]
uniqueItemHelper n = go []
    where
        go acc
            | length (deleteDups acc) >= n = return (take n (deleteDups acc))
            | otherwise = do
                newItem <- choose itemNames
                go (newItem : acc)


instance Example Room where
    example = do
        name <- choose roomNames
        numExits <- randomRIO (2, 4)
        exitList <- exampleList exitExample (return numExits)
        numObjects <- randomRIO (2, 5)
        objectList <- uniqueItemHelper numObjects
        let description = "You are in the " ++ name ++ ". This is a randomly generated room."
        return Room 
            { rname = name
            , desc = description
            , exits = exitList
            , objects = objectList
            }

instance Example Player where
    example = do
        numItems <- randomRIO (0, 5)
        inv <- uniqueItemHelper numItems 
        maxw <- randomRIO (50, 150)
        loc <- choose roomNames
        return Player
            { inventory = inv
            , maxWeight = maxw
            , location = loc
            }