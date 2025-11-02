compoundInterest :: Double -> Double -> Double -> Double
compoundInterest principal rate years =
    principal * (1 + rate) ** years

main1 :: IO ()
main1 = do
    putStrLn "Compound Interest Calculator"
    putStr "Enter principal amount: "
    p <- readLn
    putStr "Enter annual interest rate (as decimal, e.g., 0.05 for 5%): "
    r <- readLn
    putStr "Enter number of years: "
    n <- readLn
    
    let total = compoundInterest p r n
    let interestEarned = total - p
    
    putStrLn $ "Principal: $" ++ show p
    putStrLn $ "Annual rate: " ++ show (r * 100) ++ "%"
    putStrLn $ "Years: " ++ show n
    putStrLn $ "Total amount after " ++ show n ++ " years: $" ++ show (round total :: Int)
    putStrLn $ "Interest earned: $" ++ show (round interestEarned :: Int)