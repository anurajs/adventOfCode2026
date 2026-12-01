// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
import Day01

@main
struct AdventOfCode {
    static func main() {
        do{
            let input = try String(contentsOfFile: "problems/day01.txt", encoding: .utf8)
            let ids = Day01.parse(input)
            print(Day01.solve(ids))
        }catch{
            exit(1)
        }
    }
}
