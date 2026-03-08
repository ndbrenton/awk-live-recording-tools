# align_tracks.awk
# Normalize track start times relative to earliest track

function to_seconds(t,    h,m,s,a) {
    split(t,a,":")
    h=a[1]; m=a[2]; s=a[3]
    return h*3600 + m*60 + s
}

function from_seconds(sec,    h,m,s) {
    h=int(sec/3600)
    m=int((sec%3600)/60)
    s=sec%60
    return sprintf("%02d:%02d:%02d",h,m,s)
}

{
    track=$1
    time=$2
    seconds=to_seconds(time)

    if(NR==1 || seconds < min){
        min=seconds
    }

    tracks[NR]=track
    times[NR]=seconds
}

END{
    print "Normalized Track Start Times:"
    for(i=1;i<=NR;i++){
        adj=times[i]-min
        printf "%s %s\n", tracks[i], from_seconds(adj)
    }
}