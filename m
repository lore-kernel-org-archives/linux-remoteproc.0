Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059161;
	b=aZu3JRWQixBoQKb37pyyvQODE148W0B8yyDpqXWywb+CSnuE+7M3DRjJUOCrYpZcO7r6
	 ofBucaZyNL/tXwrJFCK28CKx0YN5x7fLPCRQPSelbDKoQCp0Gmr645JG1eJGor+d3lGlq
	 QHZ1VT0bWAvVCUTZn7PsKIzNfdlP5JUWhnj1tsdK4VWBNIf4NB4q0/jUrAhm28RNuv+TY
	 UQ27cJ6OopAmy2p23XcaLBdIDvlBsgsC7CVgm+6/8Ap08B8GteHUJiLulEnt3z9P+mH5M
	 Tp/XhO+W334dr0DJABKvL4T18Nskt4mocotXW7G2LtISoaZ35ieueubn5jaGflWSw+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a4V/9Jzos8hYVQSovVsekYAEk78/hbgZNEFb9W4agr8=;
	b=5bxBlk3qDFRjuFiixi4b8MH5G9kyjS/ioJl6UsuS3b1KnBklZqP7kQkIBnWgt80AodNy
	 TK7zs8FBJibrW0fmdY5x8FueEmohuygUbiOZ9gT8yl3SBqPfHeVhDYB6Hnzi3ei3GjVml
	 NJD/wrNBzhjwGBRFnMEQ3ycLlz1scxHciFVcs9ypDMWkXRXU/1kxTBLMqMUOvkjZY+1av
	 4APcWD/4ub6fsVAKhhpgaZMZEuejuW36pIqkhMv4mMrlOxnad5DdaxQ0STv/maAjNYBDt
	 6mC+j0N7qhdb/429JDurIgsPbmvDG79aioh9AV9HP4mwg5PiX4c67zf+b6SdtNZ7yWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc2Cwr0i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DADF606A329;
	Sat, 12 Dec 2026 07:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dc2Cwr0i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797059161;
	b=xXDF4xsBfuc3nNlUWMhNcZJQyULEaogzs7W8qS5myg40OoEfVaNG+9qSzUxiV/LlNeH5
	 UeYRyy3UpsKSg/THMZbvvR4Mes8nYy+HqQf5U0vgMvUfqCvML7SHDEi6lC200AvWRKMC8
	 F2nGxmv9H/DLqGAz+ERBbUWPvHyXfI/wa8OCGRlQcmbpkNX70K6evf3tiEyxBJrvuuRLL
	 9UqkLhDpG+4BCANB/eHs1ITvpfvQn7OWnYJcIZpeeRj+7C36N1M2ViHvj1188TsjqHSda
	 rQRV/tR9e7fpt3VN3p2MO62YvmBWO89VJO6U2XCv40peuC79lmGRCuEtqLEHx1Gf+sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797059161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a4V/9Jzos8hYVQSovVsekYAEk78/hbgZNEFb9W4agr8=;
	b=0cMaGr3O79Jn40gUF4HFaxlVmgms7x3og091Y4uazgiAdC/Bcl1LJU/EFZQI+VqZOEk2
	 jTIbXopMAZFXjYsgfok05n7BpD3bn5nMLkzGpQ/wD6W80xcK2MsXoc6652u5gVO5BTYLR
	 vpOmiDgAUiYzxQvyYF3V5/yPVLaprliCV6zfbISiiP6MNlvvxMqWlNPO+pe4lQRSi2RfO
	 X1YhLFwm84gZUXC4JYOqqFe9saaGwx1ekjz1O/MyRhkjY6qAMbeJHlfkTa4LMJc5zgnwi
	 REKTqR0ZAmqZKzvVS41z4jdFdOvEgql8SAncXz5/kdZXsU8ZcVXeK94kw5JgLgZISQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC2281F01562;
	Sat, 12 Dec 2026 07:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059161;
	bh=a4V/9Jzos8hYVQSovVsekYAEk78/hbgZNEFb9W4agr8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dc2Cwr0iAM/zWQHQwoCCXiCVDm8NuTaU2Idc81FhM1C+n2K2JvqHsJIajhXvH1H+r
	 pLu5kf66erHVRKE7866q2UaA+zYWYHzYoQ1g9MZsjZvpuhvFGI7FbTZ59OnpAzGV7/
	 au7dK6wH/odsgR5jFwsg9MnkBeBofYZZBAlDnlM1MrvXIYGHl4I+ViEXUs8t2uDnMy
	 Z5Pthwf0M2x8HK+63FoJg0M8TgvqjcZ5LMXw0B/9EP2F9FGX+wZojhz/mJONBPdzUW
	 xC9eJRUXwdfwlLpCOO7YcQBQuYv5OTCRfBEuNVLUaLQx1RbItg0+pbdRCnM+Rf2A6H
	 7spOCfayTlQcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77DDB52D12;
	Sat, 12 Dec 2026 07:06:00 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 08:05:59 +0100
Subject: [PATCH v2 1/3] dt-bindings: remoteproc: qcom,adsp: Add MSM8937
 ADSP compatible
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
Message-Id: <20261212-msm8937-adsp-v2-1-ea68e838b441@proton.me>
References: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
In-Reply-To: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797059158; l=1355;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=afaDekAZGWwi/pINHSAQjLdMmx4GbWJZzyS8BuI6G9w=;
 b=YwyyLAdSRG0q5ozJjIR8ROGdSF4tBp9C4UbVTtE+2qELsYnJzhu3t/SZ2XVH2hoDY1CyJ/CV5
 uyt7dRYDSvAC0Iu518Bvcekc2rSiREYyuU5TLvda6FvE+a91x9xqfKd
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add qcom,msm8937-adsp-pil to the compatible enum and to the CX
power-domains and qcom,qmp: false conditionals.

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


