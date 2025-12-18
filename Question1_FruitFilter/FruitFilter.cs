using System;
using System.Collections.Generic;
using System.Linq;

namespace Musafir_Assignments.Question1_FruitFilter {
    public class FruitFilter {
        public static void Run() {
            var list1 = new List<string> { "mango", "banana", "orange", "banana" };
            var list2 = new List<string> { "apple", "mango", "watermelon" };

            var result = GetUniqueFruits(list1, list2);

            Console.WriteLine("Q1 Output:");
            Console.WriteLine(string.Join(", ", result));
            Console.WriteLine();
        }

        private static List<string> GetUniqueFruits(List<string> list1, List<string> list2) {
            var counts = new Dictionary<string, int>();
            foreach (var fruit in list1.Concat(list2)) {
                if (counts.ContainsKey(fruit))
                    counts[fruit]++;
                else
                    counts[fruit] = 1;
            }
            return counts.Where(kvp => kvp.Value == 1).Select(kvp => kvp.Key).ToList();
        }
    }
}
