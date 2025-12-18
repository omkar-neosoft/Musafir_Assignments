using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace Musafir_Assignments.Question3_LinkedList {

    public class FindNthFromEnd {
        private class Node(int value) {
            public int Value = value;
            public Node? Next;
        }

        public static void Run() {
            var head = new Node(10) {
                Next = new Node(20) {
                    Next = new Node(30) {
                        Next = new Node(40) {
                            Next = new Node(50)
                        }
                    }
                }
            };

            int n = 2;
            int result = FindNthFromEndLinkedList(head, n);

            Console.WriteLine("Q3 Output:");
            Console.WriteLine($"Nth node from end: {result}");
            Console.WriteLine();
        }

        private static int FindNthFromEndLinkedList(Node head, int n) {
            Node fast = head;
            Node slow = head;

            for (int i = 0; i < n; i++) {
                if (fast == null)
                    throw new ArgumentException("N is greater than list length");
                fast = fast.Next;
            }

            while (fast != null) {
                fast = fast.Next;
                slow = slow.Next;
            }

            return slow.Value;
        }
    }
}
