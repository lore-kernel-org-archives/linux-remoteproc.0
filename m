Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273990;
	b=WN3bMfRRjBfzHvRjqjo0HsPsNeo+Ir9BJiU3v5wjU2UCWIDnYdWIEFzD7+ODkViYbkO1
	 IcOYOxvSNPLM0am0OBoWtMkyhYd91y0MIr9p4JRBRc0P6nXZyrG8b6oJSoQk3zpIkH3PA
	 JByfZnoknKx05qsXZoiL+hQpJpvWbMY+LKdfhirFZ1AEkx2gZCUlInXnu1uQ5hzXT4dS2
	 ffgp49lCqA8vPZ1nuG9qwlNOShQUJjetkKU7+N453TUTl9XRfDVOrITu+UblEpAg/3McU
	 p/Yv3RZxXiK8zfV0aPJ2EBdUC6KERHf2YWKKkhvkAnHBt+R/dHO1r3H1y885OGHsNjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273990;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=u5yZglkq/uWlD+MF6WgX7rLpfU6LsoxR5JS7A8iBItw=;
	b=lCTRvV9sL8OVDrT3kmnv+hkXyvfT/tpy+0LnbyBQlryEsUQJd4pjqL4HEUsu+JK98B18
	 tbPrmal1IuZ22cvJfRqzVu9qT/4ON8KgV10ZU7xccBgghAlMcYafZzfE3MhRM//v/KAwo
	 wUp1WhO7EOh+AtyDMrHRW03DlHAjME82ypi+I+itIx91cAAyKKR4dCXtKLy9VR3FrTK88
	 sYrlVqf1AxhB4h7fND75wr3jfETd4/8dlfEBLocfiRpgMXIrfrPBZTzCGqgCq04z/WsEV
	 imUk0YaQynigB2OXgDsAkDMporl2nT18omsCrh6p+7ZFwgdgkp+ltfCbpQDQHW22K8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=PVSiOMGz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AD7606A322;
	Mon, 14 Dec 2026 18:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AD7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=PVSiOMGz
ARC-Seal: i=1; a=rsa-sha256; t=1797273973; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=eNI6IH+kyh8+4TTsN5P6WnNcyo+VLQPPjyr0ubL1ns6KRkKhs62T8KC9rPDucB/piC5eoTwTmW+EDNs28MmQRwXlrg3TcrSl7uRFFc4xNbY1Np0t31ctuj8IEoMPnB8wkR/Q6fNrvMZYUuZvDm1JR+fA210OLpTkW3vguHtrV/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797273973; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=u5yZglkq/uWlD+MF6WgX7rLpfU6LsoxR5JS7A8iBItw=; 
	b=eoRytyEIz+4gKzCFzPnyOJrr0O1dON0S587r/X1djY1MeCWvXjZbYQMcPq9C9NDI+E6HY+l2dOCq+n1BJALlSslounHiXapNZX78GnJjBLarjYJDrGU+xHmvi5t8fVLy2D36fy2w2iXspOVU0EN0HuX3yLjm7SW7MqqGIAz580Y=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=PVSiOMGz3FjjbW0I5ap3Q5UK7YjKNx0q2GJpkuYRHHurBcIBLvDP/uNpnrPdRjkdVmuIMlpZFsMWWglze8fhgTuUQwXsopnUkoHDGPMSgC7qfdTQiI4jLPbRwHO3V2Fu8z5ydcJeSQNJaCTbSnoNSHRkTcNUAz2vifiLQ32OLQ0=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=u5yZglkq/uWlD+MF6WgX7rLpfU6LsoxR5JS7A8iBItw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797273971028843.7032253026514;
	Tue, 15 Dec 2026 00:16:11 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 18:45:41 +0000
Subject: [PATCH v2 1/3] dt-bindings: remoteproc: qcom,sm8550-pas: Add
 Camano ADSP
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
Message-Id: <20261214-camano-remoteproc-v2-1-a04dc8dc8d0f@inferno0230.in>
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
In-Reply-To: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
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
 Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8550-pas.yaml
index 99e9aeeb4f62..5aa4b431fe5f 100644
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
@@ -144,6 +145,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,camano-adsp-pas
               - qcom,eliza-adsp-pas
               - qcom,glymur-adsp-pas
               - qcom,glymur-cdsp-pas

-- 
2.56.1

