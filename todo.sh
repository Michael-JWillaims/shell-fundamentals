#!/bin/bash

TODO_FILE=~/todo.txt

while true 
do
echo "====== TO-DO LIST ======"
echo "1. View all tasks"
echo "2. Add a new task"
echo "3. Delete a task"
echo "4. Exit"

read -p "choose an option: " choice

case $choice in

1) 
echo "Your Tasks:"
nl -w2 -s'. ' $TODO_FILE 
;;

2)
read -p "Enter new task: " task
echo "$task" >> $TODO_FILE
echo "Task added!"
;;

3)
n1 -w2 -s'. ' $TODO_FILE
read -p "Enter task number to delete: " number 
sed -i "${number}d" $TODO_FILE
echo "Task deleted!"
;;

4)
echo "Goodbye!"
break
;;

*)
echo "Invalid option!"
;;

esac

done
