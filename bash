# **Bash scripting – practical syntax examples**

Bash is a scripting language built into most Linux distributions and macOS. A Bash script is essentially a sequence of terminal commands with programming constructs added on top.

Let's go through small examples, starting with variables and ending with complete scripts.

## **1. Variables**

```
#!/bin/bash

name="Matei"
age=19
university="POLITEHNICA"

echo "Hello, $name!"
echo "You are $age years old."
echo "University: $university"
```

Important syntax:

- No spaces around `=` when assigning variables.
- `$variable` retrieves its value.
- `${variable}` is an alternative, useful when concatenating strings.

```
name="Matei"

echo "Hello, ${name}!"
echo "Hello, $name!"
```

## **2. Reading user input**

Use `read` to get input from the terminal.

```
#!/bin/bash

echo "What is your name?"
read name

echo "Hello, $name!"
```

You can also use `-p` to display a prompt:

```
read -p "Enter your age: " age

echo "You are $age years old."
```

## **3. Command-line parameters**

When executing a script, you can pass arguments:

```
./script.sh Matei 19 Bucharest
```

Inside the script:

```
#!/bin/bash

echo "First argument: $1"
echo "Second argument: $2"
echo "Third argument: $3"

echo "All arguments: $@"
echo "Number of arguments: $#"
echo "Script name: $0"
```

| Syntax | Meaning                       |
| ------ | ----------------------------- |
| `$0`   | Script filename               |
| `$1`   | First argument                |
| `$2`   | Second argument               |
| `$@`   | All arguments                 |
| `$#`   | Number of arguments           |
| `$?`   | Exit code of previous command |
| `$$`   | Current process PID           |

Example: checking whether the user provided arguments.

```
#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: ./script.sh <name>"
    exit 1
fi

echo "Hello, $1!"
```

## **4. If / Else conditions**

Bash uses `if`, `then`, `else` and `fi` (if spelled backwards).

```
#!/bin/bash

age=20

if [ $age -ge 18 ]; then
    echo "You are an adult."
else
    echo "You are a minor."
fi
```

Common numerical operators:

| Operator | Meaning          |
| -------- | ---------------- |
| `-eq`    | Equal            |
| `-ne`    | Not equal        |
| `-gt`    | Greater than     |
| `-ge`    | Greater or equal |
| `-lt`    | Less than        |
| `-le`    | Less or equal    |

String comparisons:

```
name="Matei"

if [ "$name" = "Matei" ]; then
    echo "Hello Matei!"
fi

if [ "$name" != "Alex" ]; then
    echo "You are not Alex."
fi
```

You can combine conditions:

```
age=20
has_id=true

if [ "$age" -ge 18 ] && [ "$has_id" = "true" ]; then
    echo "Access granted."
else
    echo "Access denied."
fi
```

Bash also supports `elif`:

```
grade=8

if [ $grade -ge 9 ]; then
    echo "Excellent"
elif [ $grade -ge 5 ]; then
    echo "Passed"
else
    echo "Failed"
fi
```

## **5. While loops**

A `while` loop executes as long as its condition is true.

```
#!/bin/bash

i=1

while [ $i -le 5 ]; do
    echo "Iteration $i"
    i=$((i + 1))
done
```

Output:

```
Iteration 1
Iteration 2
Iteration 3
Iteration 4
Iteration 5
```

Notice this syntax:

```
i=$((i + 1))
```

`$(( ))` evaluates arithmetic expressions.

More arithmetic examples:

```
a=10
b=3

echo $((a + b))
echo $((a - b))
echo $((a * b))
echo $((a / b))
echo $((a % b))
```

### **Infinite loops**

```
while true; do
    echo "Running..."
    sleep 1
done
```

Use `break` to stop a loop and `continue` to skip an iteration.

```
i=0

while true; do
    i=$((i + 1))

    if [ $i -eq 3 ]; then
        continue
    fi

    if [ $i -eq 6 ]; then
        break
    fi

    echo "$i"
done
```

## **6. For loops**

The classic C-style loop:

```
for ((i = 0; i < 5; i++)); do
    echo "i = $i"
done
```

Iterating over values:

```
for name in Matei Alex Maria John; do
    echo "Hello, $name!"
done
```

Iterating over command-line arguments:

```
#!/bin/bash

for arg in "$@"; do
    echo "Argument: $arg"
done
```

Iterating over files:

```
for file in *.txt; do
    echo "Found file: $file"
done
```

## **7. Functions**

Functions allow you to reuse code.

```
#!/bin/bash

greet() {
    echo "Hello, $1!"
}

greet "Matei"
greet "Alex"
```

Functions can also return exit statuses:

```
is_adult() {
    if [ "$1" -ge 18 ]; then
        return 0
    else
        return 1
    fi
}

if is_adult 20; then
    echo "Adult"
else
    echo "Minor"
fi
```

Important: `return` in Bash returns an exit status (0–255), not an arbitrary string or number.

To return text, use `echo` and command substitution:

```
get_square() {
    echo $(($1 * $1))
}

result=$(get_square 5)

echo "Square: $result"
```

## **8. Command substitution**

One of the most useful Bash features: storing the output of a command in a variable.

```
current_date=$(date)
username=$(whoami)
files_count=$(ls | wc -l)

echo "Date: $current_date"
echo "User: $username"
echo "Files: $files_count"
```

You can use practically any command inside `$()`.

For example:

```
number=$(seq 1 10 | wc -l)

echo "Generated $number numbers."
```

## **9. Working with files**

Bash has built-in conditional operators for checking files.

```
file="data.txt"

if [ -f "$file" ]; then
    echo "File exists."
else
    echo "File does not exist."
fi
```

Common file tests:

| Operator  | Meaning                      |
| --------- | ---------------------------- |
| `-f file` | Regular file exists          |
| `-d file` | Directory exists             |
| `-e file` | Path exists                  |
| `-r file` | Read permission              |
| `-w file` | Write permission             |
| `-x file` | Execute permission           |
| `-s file` | File exists and is not empty |

Example:

```
if [ -d "documents" ]; then
    echo "Directory exists."
    ls documents
else
    mkdir documents
    echo "Created directory."
fi
```

## **10. Case statements**

Useful when implementing menus or handling multiple possible values.

```
#!/bin/bash

read -p "Choose an operation (+, -, *, /): " operation

case "$operation" in
    "+")
        echo "Addition"
        ;;
    "-")
        echo "Subtraction"
        ;;
    "*")
        echo "Multiplication"
        ;;
    "/")
        echo "Division"
        ;;
    *)
        echo "Unknown operation"
        ;;
esac
```

`*)` is the default case, similar to `default` in C or Java.

## **11. Arrays**

Bash supports indexed arrays.

```
fruits=("apple" "banana" "orange")

echo "${fruits[0]}"
echo "${fruits[1]}"

echo "All fruits: ${fruits[@]}"
echo "Number of fruits: ${#fruits[@]}"
```

Iterating:

```
for fruit in "${fruits[@]}"; do
    echo "$fruit"
done
```

Adding elements:

```
fruits+=("grape")
```

Changing an element:

```
fruits[0]="pear"
```

## **12. Useful Bash syntax shortcuts**

\| Syntax | Purpose | Example |\
\|---|---|---|\
\| `#` | Comment | `# This is a comment` |\
\| `;` | Separate commands | `echo A; echo B` |\
\| `&&` | Run next if previous succeeds | `mkdir test && cd test` |\
\| `||` | Run next if previous fails | `cd test || echo "Error"` |\
\| `>` | Redirect output (overwrite) | `echo hi > file.txt` |\
\| `>>` | Append output | `echo hi >> file.txt` |\
\| `\|` | Pipe output | `ls \| wc -l` |\
\| `$(...)` | Command substitution | `date=$(date)` |\
\| `$((...))` | Arithmetic | `sum=$((a+b))` |\
\| `!` | Negation | `if ! command; then` |

# **13. Complete example: a small interactive calculator**

Let's combine several concepts into one script.

```

#!/bin/bash

while true; do
    echo "===== CALCULATOR ====="
    echo "1. Add"
    echo "2. Subtract"
    echo "3. Multiply"
    echo "4. Exit"

    read -p "Choose: " choice

    if [ "$choice" -eq 4 ]; then
        echo "Goodbye!"
        break
    fi

    read -p "First number: " a
    read -p "Second number: " b

    case "$choice" in
        1)
            result=$((a + b))
            ;;
        2)
            result=$((a - b))
            ;;
        3)
            result=$((a * b))
            ;;
        *)
            echo "Invalid option!"
            continue
            ;;
    esac

    echo "Result: $result"
    echo
done

```

## **14. How to execute a Bash script**

Create a file:

```
nano script.sh
```

Add your code, then save it.

Make it executable:

```
chmod +x script.sh
```

Run it:

```
./script.sh
```

Alternatively, execute it directly through Bash:

```
bash script.sh
```
