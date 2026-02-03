module Player where

import Item
import Room

import Data.List

data Player = Player
    {
        inventory :: [ItemName], 
        maxWeight :: Integer,
        location :: RoomName
    }
    deriving (Show, Eq)


addItem :: ItemName -> Player -> Player
addItem itemName player = player { inventory = itemName : inventory player }

removeItem :: ItemName -> Player -> Player
removeItem itemName player = player {inventory = delete itemName (inventory player)}

newLocation :: RoomName -> Player -> Player
newLocation roomName player = player { location = roomName }

isCarryingAnything :: Player -> Bool
isCarryingAnything (Player inventory _ _) = not (null inventory)


you :: Player
you = Player
  { inventory = []
  , maxWeight = 100
  , location = "kitchen"
  }