function bh-disk-cleanup --description 'Clear regenerable caches and prune unused mise tool versions'
    argparse n/dry-run -- $argv
    or return 1

    set -l volume /System/Volumes/Data
    set -l before (df -k $volume | awk 'NR==2 {print $4}')

    # go's module cache is read-only on disk, so it has to go through `go clean`
    set -l cleaners \
        'npm cache clean --force' \
        'uv cache clean' \
        'go clean -cache -modcache' \
        'mise cache clear' \
        'mise prune' \
        'brew cleanup --prune=all'
    for cleaner in $cleaners
        set -l cmd (string split ' ' -- $cleaner)
        type -q $cmd[1]; or continue
        if set -q _flag_dry_run
            echo "would run: $cleaner"
        else
            echo "==> $cleaner"
            $cmd
        end
    end

    set -l dirs \
        ~/.npm/_npx \
        ~/.cache/puppeteer \
        ~/Library/Caches/ms-playwright \
        ~/Library/Caches/node-gyp \
        ~/Library/Caches/Yarn \
        ~/Library/Caches/'Raspberry Pi' \
        (path normalize $TMPDIR/pytest-of-$USER)

    # an app's cache is only removed while the app is closed
    set -l app_caches \
        'Google Chrome:'$HOME/Library/Caches/Google/Chrome \
        'Google Chrome:'(path dirname $TMPDIR)/X/com.google.Chrome.code_sign_clone \
        Spotify:$HOME/Library/Caches/com.spotify.client \
        Box:$HOME/Library/'Application Support'/Box/Box/cache
    for entry in $app_caches
        set -l app (string split -m 1 : -- $entry)
        if pgrep -xq $app[1]
            echo "skipping $app[2]: quit $app[1] to include it"
        else
            set -a dirs $app[2]
        end
    end

    for dir in $dirs
        test -e $dir; or continue
        if set -q _flag_dry_run
            echo "would remove: $dir ("(du -sh $dir 2>/dev/null | cut -f1 | string trim)")"
        else
            echo "==> rm -rf $dir"
            rm -rf $dir
        end
    end

    set -q _flag_dry_run; and return
    set -l after (df -k $volume | awk 'NR==2 {print $4}')
    printf 'freed %.1fG\n' (math "($after - $before) / 1048576")
end
