# Language & Schema

- Use GraphQL SDL subset: `type`, `type Query`, `type Mutation`, scalar types (Int, Float, Boolean, String, ID), lists `[T]`, non-null `T!`.
- Mapping to Swift Codable types:
  - GraphQL String -> Swift String
  - Int -> Int
  - Float -> Double
  - Boolean -> Bool
  - ID -> String
- Example schema in `Examples/schema.graphql`.
