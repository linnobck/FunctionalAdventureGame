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