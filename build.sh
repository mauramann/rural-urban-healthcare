# START FRESH
rm -rf _projectsite;

# BUILD WEBSITE
quarto render --output-dir _projectsite

# CLEAN UP
find _projectsite/ -name ".DS_Store" -exec rm -f {} + 

# GITHUB SYNC
printf 'Would you like to push to GITHUB? (y/n)? '
read answer
if [ "$answer" != "${answer#[Yy]}" ] ;then 

    # SYNC TO LOCAL REPO TO CLOUD 
    read -p 'ENTER MESSAGE: ' message
    echo "commit message = "$message; 
    git add ./; 
    
    # MAIN BRANCH
    git commit -m "$message"; 

    # PUSH MAIN BRANCH
    git push

else
    echo NOT PUSHING TO GTIHUB!
fi

# Prompt the user to push the website
read -p "Do you want to push the website? " -n 1 -r
echo    
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Pushing the website"
    # Push the website to remote server
    rsync -avz # domain information redacted
else
    echo "Not pushing the website"
fi
