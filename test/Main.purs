module Test.Main where

import Prelude

import Data.Maybe (Maybe(..))
import Data.Nullable (Nullable, notNull, null, toMaybe, toNullable)
import Effect (Effect)
import Test.Assert (assertEqual)

main :: Effect Unit
main = do
  assertEqual
    { actual: toMaybe (null :: Nullable Int)
    , expected: Nothing
    }
  assertEqual
    { actual: toMaybe (notNull 42)
    , expected: Just 42
    }
  assertEqual
    { actual: toMaybe $ toNullable (Nothing :: Maybe Number)
    , expected: Nothing
    }
  assertEqual
    { actual: toMaybe $ toNullable (Just 42)
    , expected: Just 42
    }
  assertEqual
    { actual: toMaybe $ toNullable (Just "")
    , expected: Just ""
    }
  assertEqual
    { actual: toMaybe $ toNullable (Just 0)
    , expected: Just 0
    }
  assertEqual
    { actual: toMaybe $ toNullable (Just false)
    , expected: Just false
    }
  assertEqual
    { actual: toNullable Nothing == toNullable (Just 42)
    , expected: false
    }
  assertEqual
    { actual: toNullable (Just 42) == toNullable (Just 42)
    , expected: true
    }
  assertEqual
    { actual: (null :: Nullable Int) == (null :: Nullable Int)
    , expected: true
    }
  assertEqual
    { actual: toNullable Nothing `compare` toNullable (Just 42)
    , expected: LT
    }
  assertEqual
    { actual: toNullable (Just 1) `compare` toNullable (Just 2)
    , expected: LT
    }
  assertEqual
    { actual: toNullable (Just 2) `compare` toNullable (Just 1)
    , expected: GT
    }
  assertEqual
    { actual: show (null :: Nullable Int)
    , expected: "null"
    }
  assertEqual
    { actual: show (notNull 42)
    , expected: "42"
    }
