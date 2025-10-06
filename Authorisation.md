# GitHub


## adding authorization to the site.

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
</details>

