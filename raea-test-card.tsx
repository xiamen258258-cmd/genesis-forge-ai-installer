// check: frames 0,75,149
import { AbsoluteFill, Composition, Sequence, interpolate, registerRoot, useCurrentFrame } from "raea";

function Card() {
  const frame = useCurrentFrame();
  const opacity = interpolate(frame, [0, 20], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  const y = interpolate(frame, [0, 20], [80, 0], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  return (
    <AbsoluteFill style={{ background: "#0b0f0d", justifyContent: "center", alignItems: "center" }}>
      <div style={{ opacity, transform: `translateY(${y}px)`, background: "#fff", borderRadius: 48, padding: "80px 90px", textAlign: "center" }}>
        <div style={{ color: "#0b6e4f", fontSize: 42, letterSpacing: 8, marginBottom: 30 }}>GENESIS FORGE</div>
        <div style={{ color: "#111", fontSize: 110, fontWeight: 700, marginBottom: 20 }}>Aurora Mug</div>
        <div style={{ color: "#555", fontSize: 64 }}>$24</div>
      </div>
    </AbsoluteFill>
  );
}

function Cta() {
  const frame = useCurrentFrame();
  const opacity = interpolate(frame, [0, 15], [0, 1], { extrapolateLeft: "clamp", extrapolateRight: "clamp" });
  return (
    <AbsoluteFill style={{ justifyContent: "flex-end", alignItems: "center", paddingBottom: 160 }}>
      <div style={{ opacity, background: "#0b6e4f", color: "#fff", fontSize: 54, fontWeight: 700, borderRadius: 999, padding: "28px 80px" }}>SHOP NOW</div>
    </AbsoluteFill>
  );
}

registerRoot(() => (
  <Composition id="product-card" width={1080} height={1080} fps={30} durationInFrames={150}
    component={() => (
      <>
        <Sequence from={0} durationInFrames={150}><Card /></Sequence>
        <Sequence from={90} durationInFrames={60}><Cta /></Sequence>
      </>
    )}
  />
));
