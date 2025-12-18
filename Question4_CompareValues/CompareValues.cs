using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Musafir_Assignments.Question4_CompareValues {
    public class CompareValues {
        public static void Run() {
            int A = 10;
            int B = 20;

            Console.WriteLine("Q4 Output:");
            Console.WriteLine(Compare(A, B));
            Console.WriteLine();
        }

        private static string Compare(int A, int B) {
            return new Dictionary<int, string>
            {
                { 1, "A is greater" },
                { -1, "B is greater" },
                { 0, "Both are equal" }
            }[Math.Sign(A - B)];
        }
    }
}
