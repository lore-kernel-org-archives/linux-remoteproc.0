Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239858;
	b=Fa3M1wtdWh/op4Cr5E6x34RBjOwoQ/HaI6HuQ0Yxp6sok2zqUxeJVQBZzR9oUikP5Yg6
	 uVFJ6vkZbNx0X4QlIZCVfD+cq1oG9nsLAO7x4hgs+rwCIqFC+lOY3d9ZvCG0Y6BKNC0Tx
	 m1HOTMmvWYVyAWW8DWZkMSsOtcEowHgaMMxJBTgnhQHm7Q476DOJzqiH2eIVink03HTAy
	 hTQ+LwaHrIdI5wLJnS5aDLxtw62vJu10Yf+z9ZHbfqt8sd5IoMS78VmYCqFiLFcyy0jnd
	 G7Lciv0YdLPhjDNPjkN3S7D/PncaCE+Sz0VNpsfIuqLs7gZ84S3+fKiYfpYr9P5e5Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239858;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=vGTwKd2RgAaWon0IHxoohNZLQVqBVbtp2AZUFRwOaK0=;
	b=NzaS4xrqeODxBth1nESDiqK5uduFlW+M55S2nvbrLgWqTk95DXqq1bAfIfJn75AEZNRc
	 Ur0zMsTI76NpmTYT/u8a+lszwJrN5aH13g2ZVuDHZgOVIM3Zd7QYLNRksddHXIgcfcg50
	 hv9Ls45f7HuEJZfcE6h5WqwkNVXQPTH+WiAzT8zANFMa96/qk85aHIn5osaJUq/I2+rMa
	 9KuS59QNCnqmnbXxlTKelPEP1U+7IO7f9pndMh0eTjGu1oi9sy7vN+h8YqSQfep42tdqY
	 eTxOoQi0q2Muo7rKG2JiPmuvKrYDUMM1qO09bmprtUP9j/CBrgvbSGfrDv9tv4AmGqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=U+mCborE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F46606BF63;
	Mon, 14 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F46606BF63
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=U+mCborE
ARC-Seal: i=1; a=rsa-sha256; t=1797239839; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=fXFSdqtG1lsppmgQmOsDvnnFOJmNMA20L6iuDO63phR0sn31qHnrJmniLsvMvKUVneB8c1CKzSrgnQ+NZ7VsUJD2DlFFbtxXQx+5AerMjLVr6u2iJMt0q8KrH6J0dzbzQfuiP8uil+vzv11SOKAVn/NR6svgL1XDwu11C1t5XSA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797239839; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vGTwKd2RgAaWon0IHxoohNZLQVqBVbtp2AZUFRwOaK0=; 
	b=UzN5lhO50C/UMuSh9SgDY3hvhtql70Xx6uFmHdRZe6tJEpNYCk95mWJhkVULvyX8D1rOBZlfpfZmGAZFoI7lM5TL7oV3IoI4ftvyI2Tr89vzNd+oiVuCpLJUpFeJ+HKi9ED7/oLfA9/rWGtFqHkKo7GLLhSsHcYR4BklXFcHtXs=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=U+mCborEPpA9kXEO3pWb1UXiGG1sRT5FfmT1s+djasw9AZxQdhtTuQjl4Ons0vL6XBSszqr6b6SWMI6XSKUY6wtKH+Cc2jiDxCyuw2zGZVpGsMLlPXjObL0b9IlkvzwtD3zKxYOspUdxLlGiQpXuB5VAtLujjB5RC+7Brp5xqpA=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=vGTwKd2RgAaWon0IHxoohNZLQVqBVbtp2AZUFRwOaK0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797239837397796.8089274978879;
	Mon, 14 Dec 2026 14:47:17 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 09:17:09 +0000
Subject: [PATCH 1/3] dt-bindings: remoteproc: qcom,sm8550-pas: Add Camano
 ADSP
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-camano-remoteproc-v1-1-baa2d65934cd@inferno0230.in>
References: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
In-Reply-To: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the compatible string for the ADSP Peripheral Authentication
Service on the Qualcomm Camano SoC. It is compatible with the SM8550 ADSP
and can fallback to it, except for one additional interrupt
("shutdown-ack").

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
index 99e9aeeb4f62..7845e984ce97 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
@@ -34,6 +34,7 @@ properties:
           - const: qcom,hawi-cdsp-pas
       - items:
           - enum:
+              - qcom,camano-adsp-pas
               - qcom,eliza-adsp-pas
               - qcom,glymur-adsp-pas
               - qcom,hawi-adsp-pas

-- 
2.56.1

