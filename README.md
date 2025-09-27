PHP Switch Script
=================

A simple Bash script to **list** and **switch** between multiple PHP versions installed on Ubuntu/Debian using `update-alternatives`. It’s useful if you installed PHP from the official Ubuntu repos (e.g., PHP 7.4, 8.1, 8.2, 8.3) and want to quickly switch between them.

📦 Installation
---------------

1.  Clone this repository or download `php-switch.sh`:
    
        git clone https://github.com/DyanGalih/php-switch.git
        cd php-switch
    
2.  Make the script executable:
    
        chmod +x php-switch.sh
    
3.  (Optional) Add an alias to your `~/.bashrc` or `~/.zshrc` for convenience:
    
        echo 'alias php-switch="$HOME/php-switch.sh"' >> ~/.bashrc
        source ~/.bashrc
    

🚀 Usage
--------

Run the script directly:

    ./php-switch.sh --help
    ./php-switch.sh list
    ./php-switch.sh use 8.3
    ./php-switch.sh use 8.2

Or use the alias if you added one:

    php-switch --help
    php-switch list
    php-switch use 8.3

📝 Commands
-----------

Command

Description

`list`

List all installed PHP versions and show the current active one

`use <version>`

Switch to a specific PHP version (e.g. `php-switch use 8.3`)

`--help` or `help`

Show help message

⚠️ Requirements
---------------

*   Ubuntu/Debian with multiple PHP versions installed via `apt`.
*   `update-alternatives` must be available (default in Ubuntu/Debian).
*   Run `sudo apt install php8.2 php8.3` (etc.) to install desired versions.

📖 Example
----------

    $ php-switch list
    Installed PHP versions:
    php7.4
    php8.1
    php8.2
    php8.3
    
    Current PHP:
    PHP 8.1.23 (cli) (built: Aug 29 2023 10:00:00) ( NTS )
    
    $ php-switch use 8.3
    ✅ Switched to PHP 8.3
    PHP 8.3.11 (cli) (built: Sep 14 2024 12:00:00) ( NTS )

🔑 License
----------

This project is licensed under the MIT License. You are free to use, modify, and distribute it.
