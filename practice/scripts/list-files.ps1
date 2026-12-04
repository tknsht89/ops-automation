# Lists every file in the shared folder.
# Written by the previous IT staff member.

$target = ".\practice\shared-foldr"
Get-ChildItem -Path $target -Recurse -File
