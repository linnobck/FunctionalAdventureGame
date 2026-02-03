module Item where

import qualified Data.Map as M

type ItemName = String
type Universe = M.Map String Item

data Item = Item
  { iname :: ItemName
  , weight :: Integer }
  deriving (Show, Eq)


mkUniverse :: [Item] -> Universe
mkUniverse items = M.fromList (map (\item -> (iname item, item)) items)

pot :: Item
pot = Item
  { iname = "pot"
  , weight = 2
  }

jug :: Item
jug = Item
  { iname = "jug"
  , weight = 1
  }

sandbag :: Item
sandbag = Item
  { iname = "sandbag"
  , weight = 50
  }

stove :: Item
stove = Item
  { iname = "stove"
  , weight = 100
  }

couch :: Item
couch = Item
  { iname = "couch"
  , weight = 100
  }

tarragon :: Item
tarragon = Item
  { iname = "tarragon"
  , weight = 1
  }

beans :: Item
beans = Item
  { iname = "beans"
  , weight = 1
  }

grill :: Item
grill = Item
  { iname = "grill"
  , weight = 90
  }

bed :: Item
bed = Item
  { iname = "bed"
  , weight = 150
  }

univ :: Universe
univ = mkUniverse [stove, pot, couch, sandbag, jug, grill, bed, tarragon, beans]

itemNames :: [ItemName]
itemNames = M.keys univ