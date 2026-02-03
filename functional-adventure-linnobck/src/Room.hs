module Room where

import Item
import Direction

type RoomName = String
type Exit = (Direction, RoomName)

data Room = Room
    {
        rname :: RoomName, 
        desc :: String, 
        exits :: [Exit], 
        objects :: [ItemName]
    }
    deriving (Show, Eq)

kitchen :: Room
kitchen = Room
  { rname = "kitchen"
  , desc = "You are in a clean and spaceous kitchen"
  , exits = [(N, "yard"), (S, "livingRoom"), (E, "pantry")]
  , objects = ["pot", "stove"]
  }

pantry :: Room
pantry = Room
    { rname = "pantry"
    , desc = "You are in a small pantry"
    , exits = [(W, "kitchen")]
    , objects = ["beans", "tarragon"]
    }


yard :: Room
yard = Room
    { rname = "yard"
    , desc = "You are in the cold yard"
    , exits = [(S, "kitchen")]
    , objects = ["grill"]
    }


livingRoom :: Room
livingRoom = Room
    { rname = "livingRoom"
    , desc = "You are in a cozy warm living room"
    , exits = [(N, "kitchen"), (S, "bedroom")]
    , objects = ["couch", "jug", "sandbag"]
    }


bedroom :: Room
bedroom = Room
  { rname = "bedroom"
  , desc = "You are in a nice bedroom"
  , exits = [(N, "livingRoom")]
  , objects = ["bed"]
  }


roomNames :: [RoomName]
roomNames = [rname kitchen, rname pantry, rname yard, rname livingRoom, rname bedroom]

