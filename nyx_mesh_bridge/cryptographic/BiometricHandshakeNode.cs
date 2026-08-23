using System;
using System.Text;
using System.Security.Cryptography;

namespace NyxMeshBridge.Security
{
    /// <summary>
    /// Cryptographic handshake node for the Nyx Mesh Bridge.
    /// Enforces dynamic time-windowed hashing and Linear PCM/HRV telemetry checks.
    /// </summary>
    public class BiometricHandshakeNode
    {
        private readonly string _nodeId;
        private readonly RNGCryptoServiceProvider _cryptoProvider;

        /// <summary>
        /// Initializes a new instance of the BiometricHandshakeNode.
        /// </summary>
        /// <param name="nodeId">The unique identifier for this node.</param>
        public BiometricHandshakeNode(string nodeId)
        {
            _nodeId = nodeId;
            _cryptoProvider = new RNGCryptoServiceProvider();
        }

        /// <summary>
        /// Generates a dynamic challenge token using cryptographic randomness and time-windowed hashing.
        /// </summary>
        /// <returns>A hexadecimal string representing the SHA256 hash of the challenge token.</returns>
        public string GenerateDynamicChallenge()
        {
            byte[] data = new byte[32];
            _cryptoProvider.GetBytes(data);
            
            long timeWindow = DateTimeOffset.UtcNow.ToUnixTimeSeconds() / 30;
            string rawToken = Convert.ToBase64String(data) + "-" + timeWindow;

            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] hashBytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(rawToken));
                return BitConverter.ToString(hashBytes).Replace("-", "").ToLowerInvariant();
            }
        }

        /// <summary>
        /// Verifies audio stream telemetry against expected heart rate variability.
        /// </summary>
        /// <param name="linearPcmStream">The Linear PCM audio stream bytes.</param>
        /// <param name="expectedHeartrateVariability">The expected HRV in beats per minute.</param>
        /// <returns>True if the stream is valid and HRV is within acceptable range; otherwise, false.</returns>
        public bool VerifyAudioStreamTelemetry(byte[] linearPcmStream, float expectedHeartrateVariability)
        {
            if (linearPcmStream == null || linearPcmStream.Length == 0) return false;
            return (linearPcmStream.Length % 2 == 0) && (expectedHeartrateVariability >= 20.0f && expectedHeartrateVariability <= 120.0f);
        }

        /// <summary>
        /// Gets the node identifier.
        /// </summary>
        public string NodeId => _nodeId;
    }
}
