Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970130;
	b=FXNkjwIbVQK3tvJ/4m5zMxv92SM0b3iG9t7qnYRFDkisB9QkkYbJ5IMjucTzg+sPMTT0
	 aK6LMyoLaEOro7M+nHSrSF0fbb7EYiJiLsZRHsRLPL9wWrkqez5kFu9U5U3/kVt6Fu4wm
	 W0tIeBYJ2NPo5qj4lB88fSxoTo2sVIfqUArj/dZRKcdQJhOeTZ9qi54t4lstWF1QnIvLg
	 4Nq6uAbwduDNOjEZTNZWxnZ8kzACvoYdfYLBC5l5Bc0HJA3syAWez8cPBwXAtHljKmWrn
	 I4kkkj/pG9gmYaoYCYCSVWVvv4cAhsX+zQbHrtPUJhMKvqaI37pIxMicWl9rSypMF3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970130;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FACtdaC7I39jfPukExfWoWe16Mlj2qI4OhXXie5DmfM=;
	b=fBfbi5PUGA65J/lBggYlSnXRGoM89irH6Ff22ab79U6ofS2hDfF392xoApAOKzrmCt3y
	 F9VppvsTo5GNl8YQWlmDrQ9/SPlRmhDYTTgxIw6CoF04qJVL1kStJoeDhsEm8btoNO6yG
	 1Cm21Ei5R0uRG8K6Enp8t6OkVfUUCWT2YxYHQf+MP17f4bmAekNkbB6W1M+xgyBm08sZM
	 q8ukKTRhBFyrub7kcfznCGtu5lJdf+IXgdeqpIESN029P7RwCDrouS89uzSlNT1/K3O+m
	 2D6xGv7R9eN9+lsQNbyuJcr2O0LV9ehvEG/vhHjG82+Ksb8d2EPkEpI34HmiZF474GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpBlI+tI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EECA606A680;
	Fri, 11 Dec 2026 06:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpBlI+tI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970130;
	b=IcPH7oXXT0j0m1wxesChy/aic27tQlf34BZEB3aGwl242IyfKqJLypStPyLdc9nDDgYD
	 GXw6F2RS8TFJXnTdKDeWHapLpCy1iiW5eC907JLnHWMMslYiuAIvHgMI4ffzYBlltYzoS
	 0gEOVAM9CSGf4ffa6t/p6JuV8KySgbcXwwrzL0LCuPgysEAvhp51pMKKFACv7pfKubLat
	 +2zLIas2xcMm8A62vKeWpju8BVF365Z19yQRRsn5HosF1KUD9pMxko1E7sSL2jagc1CTM
	 L/P+jv2DFj35a5vGT80HW/FHsSKGVlzUjFSiM6f3Msr+o5oZBD8Xgdu1NC8Zs6kauhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970130;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FACtdaC7I39jfPukExfWoWe16Mlj2qI4OhXXie5DmfM=;
	b=fnchm6hqn0a1CNiswanTccersDqxUvzjzofJatjpO4O5mlJi2fqIAij+AqN/80Jk+yQd
	 9/3eM4mJP9itdO1XDmnU5J0m4BqdAoKGpzBujHDyVWIhonONSfd0C1P1ymmEZ/wj32iu2
	 Autf4sC0+FXVbeiJXSBc7SvSsxcnK3SAifAa7zmfgwdQoY+rTorxyiNUPkDx4AX/SMXkt
	 3eZ6trkgRAcU8hHlwSDpUSpj1gNF7I2xg8G8eRxYrDrIrnEI/lGtKYVqlr3sW27oFumAT
	 Xr9zHCunpnzecy/OLaUKihnL8ULiz5Ar246qODGsLpzEftHskR83pSD+kPT4sCvMCkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3D411F0092B;
	Fri, 11 Dec 2026 06:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970130;
	bh=FACtdaC7I39jfPukExfWoWe16Mlj2qI4OhXXie5DmfM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RpBlI+tI/8R/7p1wkRraXq5Sx2qUsFCLmIE4+NIWHjjtN5xLeHiK7G35IGAI1Js+e
	 LvJz+9eZPzz+oTFeyY70U5v3E30ENt54fLF4Ft97ZwGIBMKYG5RZwB8f0t72UL7UY8
	 eK1yR1tuWPtsxKQTkK4Z9xiqUYFx/FOlur7YagLkd6BNWA02/vfC08EvDLWq33bDZ1
	 xo3Y+S4+CsmqISkLtDRVc1dA+QqCrb3y2MdQLaSPE+GYR9DzPFDvPc1ahIdnDjXD0I
	 gI/ItIAuKbVmD9dVuLCf4SweRruYib+h/3wA0nAVK0MQwfe8uBtFj3VvT5j2vsOzF+
	 vjVIX/MoDiWyg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2EC7252567;
	Fri, 11 Dec 2026 06:22:09 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 07:22:05 +0100
Subject: [PATCH 1/3] dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP
 compatible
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
Message-Id: <20261211-msm8937-adsp-v1-1-769130a489df@proton.me>
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
In-Reply-To: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970127; l=1511;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=XtpXYhXHO6fT4tbWIXRnvr2H25QhegKFcV3Hvk557dg=;
 b=a2aOQ/gdmb5p9bh7vjcNFIFueJvCec7WDkCmYxixuK5lLF+cshwfM5R4gPV0mZTDWNDJA3e0G
 8vBJCyOUU1tCZn3wyFa5vYHI2a2Z/GHcyzMvdEqoFrMmco6+uftXYmU
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

MSM8937 exposes an ADSP PAS remoteproc identical in binding
requirements to MSM8953/MSM8996: it uses the CX power domain and
has no QMP side-channel. Add qcom,msm8937-adsp-pil to the
compatible enum and to both conditionals (CX power-domains and
qcom,qmp: false).

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 7e8ecae8e..813f926bc 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     enum:
       - qcom,msm8226-adsp-pil
+      - qcom,msm8937-adsp-pil
       - qcom,msm8953-adsp-pil
       - qcom,msm8974-adsp-pil
       - qcom,msm8996-adsp-pil
@@ -95,6 +96,7 @@ allOf:
           contains:
             enum:
               - qcom,msm8226-adsp-pil
+              - qcom,msm8937-adsp-pil
               - qcom,msm8953-adsp-pil
               - qcom,msm8974-adsp-pil
               - qcom,msm8996-adsp-pil
@@ -153,6 +155,7 @@ allOf:
           contains:
             enum:
               - qcom,msm8226-adsp-pil
+              - qcom,msm8937-adsp-pil
               - qcom,msm8953-adsp-pil
               - qcom,msm8974-adsp-pil
               - qcom,msm8996-adsp-pil

-- 
2.56.1


