# How to configure

## Configure the categories

## Configure the default download path

## Configure the finish download script

Go to Options -> Downloads -> Run external program -> Run on torrent finished, paste in:

```
/config/after-completion/after-completion.sh "%N" "%L" "%G" "%F" "%R" "%D" "%C" "%Z" "%T" "%I" "%J" "%K"
```
