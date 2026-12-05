void mainImage(out vec4 color, in vec2 pixel) {
    color = texture(iChannel0, pixel / iResolution.xy);
    vec2 halfCell = vec2(iCurrentCursor.z, -iCurrentCursor.w) * 0.5;
    vec2 end = iCurrentCursor.xy + halfCell;
    vec2 start = iPreviousCursor.xy + halfCell;
    vec2 path = end - start;
    float along = clamp(dot(pixel-start,path)/max(dot(path,path),1.0),0.0,1.0);
    float distanceToPath = length(pixel - mix(start,end,along));
    float fade = clamp(1.0-(iTime-iTimeCursorChange)*8.0,0.0,1.0);
    color.rgb = mix(color.rgb,vec3(0.22,0.93,1.0),0.55*along*fade*(1.0-smoothstep(0.8,2.8,distanceToPath)));
}
