# GitHub


<<<<<<< HEAD
## adding authorization to the site.
=======
<<<<<<< HEAD
## adding authorization to the site.
=======
## adding authorization to the instance.
>>>>>>> 87a622d (Reattach repository after lost .git; commit local changes)
>>>>>>> 0890c1f (Reattach repository after lost .git; commit local changes)

#### private key
nano ~/.ssh/github
paste private key (received from BlueMarloc)

## permissions
sudo chmod 600 ~/.ssh/github

## create ~/.ssh/config

```
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/github
  IdentitiesOnly yes" >~/.ssh/config
```
