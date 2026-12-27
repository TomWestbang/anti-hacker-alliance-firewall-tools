<?php
/**
 * Anti-Hacker-Alliance Real-Time IP Reputation Check (PHP)
 * Blocks high-risk IPs, bots, and proxies before login or registration.
 */
function checkVisitorIpReputation($apiKey, $riskThreshold = 70) {
    $ip = isset($_SERVER['REMOTE_ADDR']) ? $_SERVER['REMOTE_ADDR'] : '';
    if (!filter_var($ip, FILTER_VALIDATE_IP, FILTER_FLAG_IPV4)) {
        return true;
    }

    $url = 'https://anti-hacker-alliance' . '.com/api/check.php?ip=' . urlencode($ip);
    $ch  = curl_init($url);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    curl_setopt($ch, CURLOPT_TIMEOUT, 3);
    curl_setopt($ch, CURLOPT_HTTPHEADER, array('X-API-Key: ' . $apiKey));
    $response = curl_exec($ch);
    curl_close($ch);

    if (!$response) {
        return true; // Fail-open if API is unreachable
    }

    $data = json_decode($response, true);
    if (isset($data['whitelisted']) && $data['whitelisted'] === true) {
        return true;
    }

    if (isset($data['risk_score']) && (int)$data['risk_score'] >= $riskThreshold) {
        http_response_code(403);
        exit('Access denied: Your IP address has been flagged for malicious activity.');
    }

    return true;
}

// Usage example:
// checkVisitorIpReputation('YOUR_FREE_API_KEY', 70);
