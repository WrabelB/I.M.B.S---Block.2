// Full-screen filter, applied in oGame's Post Draw event:
// colour blindness correction / simulation first, then brightness (gamma).
// Keep the comments ASCII-only, some shader compilers fail on other characters.

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float u_type; // 0 none, 1 protanopia, 2 deuteranopia, 3 tritanopia
uniform float u_severity; // 0..1
uniform float u_correct; // 1 = on
uniform float u_simulate; // 1 = on
uniform float u_gamma; // 1 = neutral

// What a colour-blind person sees. The matrices are from Machado, Oliveira & Fernandes (2009),
// each row says how much red, green and blue the new channel is made of.
vec3 cvd_simulate(vec3 c, float type, float sev)
{
    vec3 r0;
    vec3 r1;
    vec3 r2;
    if (type < 1.5) {
        // protanopia
        r0 = vec3( 0.152286,  1.052583, -0.204868);
        r1 = vec3( 0.114503,  0.786281,  0.099216);
        r2 = vec3(-0.003882, -0.048116,  1.051998);
    } else if (type < 2.5) {
        // deuteranopia
        r0 = vec3( 0.367322,  0.860646, -0.227968);
        r1 = vec3( 0.280085,  0.672501,  0.047413);
        r2 = vec3(-0.011820,  0.042940,  0.968881);
    } else {
        // tritanopia
        r0 = vec3( 1.255528, -0.076749, -0.178779);
        r1 = vec3(-0.078411,  0.930809,  0.147602);
        r2 = vec3( 0.004733,  0.691367,  0.303900);
    }
    vec3 sim = vec3(dot(r0, c), dot(r1, c), dot(r2, c));
    return clamp(mix(c, sim, sev), 0.0, 1.0);
}

// Daltonization: the part of the colour the player can't see (err) is moved
// into channels they can still tell apart
vec3 cvd_correct(vec3 c, float type, float sev)
{
    vec3 err = c - cvd_simulate(c, type, sev);
    vec3 shift;
    if (type < 2.5) {
        // red-green deficiency: into green and blue
        shift = vec3(0.0, 0.7 * err.r + err.g, 0.7 * err.r + err.b);
    } else {
        // blue-yellow deficiency: into red and green
        shift = vec3(err.r + 0.7 * err.b, err.g + 0.7 * err.b, 0.0);
    }
    return clamp(c + shift, 0.0, 1.0);
}

void main()
{
    vec4 base = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
    vec3 c = base.rgb;

    if (u_type > 0.5) {
        if (u_correct > 0.5) {
            c = cvd_correct(c, u_type, u_severity);
        }
        // simulating the corrected image shows how much the correction helps
        if (u_simulate > 0.5) {
            c = cvd_simulate(c, u_type, u_severity);
        }
    }

    c = pow(clamp(c, 0.0, 1.0), vec3(1.0 / u_gamma));

    gl_FragColor = vec4(c, base.a);
}
