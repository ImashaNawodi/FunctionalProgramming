solveQuadratic :: Double -> Double -> Double -> (Double, Double)
solveQuadratic a b c
    | discriminant < 0 = error "No real roots (discriminant < 0)"
    | otherwise = (root1, root2)
    where
        discriminant = b * b - 4 * a * c
        root1 = (-b + sqrt discriminant) / (2 * a)
        root2 = (-b - sqrt discriminant) / (2 * a)

solveQuadraticSafe :: Double -> Double -> Double -> Maybe (Double, Double)
solveQuadraticSafe a b c
    | a == 0 = Nothing  
    | discriminant < 0 = Nothing  
    | otherwise = Just (root1, root2)
    where
        discriminant = b * b - 4 * a * c
        root1 = (-b + sqrt discriminant) / (2 * a)
        root2 = (-b - sqrt discriminant) / (2 * a)

main2 :: IO ()
main2 = do
    putStrLn "Quadratic Equation Solver: ax^2 + bx + c = 0"
    putStr "Enter coefficient a: "
    a <- readLn
    putStr "Enter coefficient b: "
    b <- readLn
    putStr "Enter coefficient c: "
    c <- readLn
    
    case solveQuadraticSafe a b c of
        Just (root1, root2) -> do
            putStrLn $ "Root 1: " ++ show root1
            putStrLn $ "Root 2: " ++ show root2
            putStrLn $ "Equation: " ++ show a ++ "x^2 + " ++ show b ++ "x + " ++ show c ++ " = 0"
        Nothing -> putStrLn "No real roots exist for these coefficients"