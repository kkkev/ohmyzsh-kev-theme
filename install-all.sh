#!/bin/bash
# Install zsh, oh-my-zsh, and kev theme on remote hosts

set -e

HOSTS="fred scooby shaggy roger"

for host in $HOSTS; do
    echo "========================================="
    echo "Installing on $host..."
    echo "========================================="

    # Copy files
    echo "Copying files to $host..."
    scp kev.zsh-theme install-remote.sh $host:/tmp/

    # Install zsh and run installation
    echo "Installing zsh and theme on $host..."
    ssh $host 'bash -s' << 'ENDSSH'
        # Check if zsh is installed
        if ! which zsh &> /dev/null; then
            echo "Installing zsh..."

            # Detect OS and install zsh
            if [ -f /etc/os-release ]; then
                . /etc/os-release
                case "$ID" in
                    ubuntu|debian)
                        sudo apt-get update
                        sudo apt-get install -y zsh
                        ;;
                    centos|rhel|fedora)
                        sudo yum install -y zsh
                        ;;
                    arch)
                        sudo pacman -S --noconfirm zsh
                        ;;
                    *)
                        echo "Unknown OS: $ID"
                        echo "Please install zsh manually"
                        exit 1
                        ;;
                esac
            else
                echo "Cannot detect OS. Please install zsh manually."
                exit 1
            fi
        else
            echo "zsh already installed"
        fi

        # Run the installation script
        bash /tmp/install-remote.sh

        # Change default shell to zsh
        if [ "$SHELL" != "$(which zsh)" ]; then
            echo "Changing default shell to zsh..."
            sudo chsh -s $(which zsh) $(whoami) || echo "Could not change shell automatically. Run: chsh -s \$(which zsh)"
        fi
ENDSSH

    echo "✓ Installation complete on $host"
    echo ""
done

echo "========================================="
echo "All installations complete!"
echo "Users will need to log out and log back in for shell changes to take effect."
echo "========================================="
