Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581793;
	b=kuD7YIzUcZCVeS240WXrU6Wmjk+tT+GX37og2JkzKGoY7Fn8S6ulGbE2PuffRyFGZYe2
	 yyUoXJucTWgE+fr7zZFp3K+r6tvguOo8VnbqaUx2JYJbyv4xZXHat9huxEZQkd/UHAEYE
	 WikOVJ/iq6TVg0JqaSDMkAyTxKu7PR2Tj2nD8FOXIUM0a2193x0XhtjJwWLQC9Jtr+mgl
	 oiRAOetppIu4euxeuAG1BLuglKofA/GGeL/vl+0VIjPHwB5cl1akk9sH8KR66fAnvvOov
	 F29BQDtUi07BaWom6lgTvjw0ljUcglvIFYkb87upy0IHXsNmNXqr6ZSSX0iUNcSwQqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581793;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VtpWkvcf6j8vCQMUj/VgdFcCyZ52b4AB/mHAaFFtSSk=;
	b=qqE25EF+5cWJtzH2nH/bvMo3/x8O8Vw8rWoblzpClTvUBI/1Xh2bDC4MA5V1m1vGXoLk
	 F3FpMO1sAg4i032WEywMpJGDjzywxPceFtmHum7NbVaLxcQ+YiCWV9r7uP/+r7IXWhgtq
	 HiXW9jIg/pccAOknNPLrN4+Cekru7gfUMepVqAVgsMy2jUQByfhjg1hQKBKbBDY3lFwRh
	 q7QfFohwThk/c5HNLfbz9tV+coOsTKsA4dDGd77p81bWya7poCVI8YY7Kf8USgOU3fxN/
	 OcYC7gmAvKuZnwBoAMWh4S9qcYdLyvY0WxwRvdXsl1L2WMuJ0+EDKOa79y9m5NGE3mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMVh2sLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA6E606A32E;
	Fri, 18 Dec 2026 08:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMVh2sLi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797581793;
	b=qgCbJMY9AkCW+x+drg59H5xBLugBN7Sf1AyWzmpI/7meBf8VTLhmZYeOJ5I8ZGlRdl2J
	 zUtUA9FkeDNvdTW5/mk0+TSbEhDYbdAvgILqPuKnpvBWAiQby+Ev0COnmbto+5Y90p2/s
	 Gr/411zClaaTUVlLU5LaCT2qigfARgbq6xsQm/pAqvDbZEYoxDTPIJ/AOF+wZ4+y8sk1O
	 od9765QimUk4t4qDKPic7w/LwkwOYs5q+3gzK5Bij5cr8ucto8d7Lo2duWqdqG+vEZ/bZ
	 Ek3FCID1bKC/4Uhlh9H37zjsRvmP3ok4eeX3TKYWBIu6CyVwcUUgjuyqqCfdSFo93SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VtpWkvcf6j8vCQMUj/VgdFcCyZ52b4AB/mHAaFFtSSk=;
	b=OsQex27IZhG1HUpi1phFDN3N900fC9xbpapynP04dhGgfdMNflvIaPXAJ3ye9DsTStAq
	 e25NSP3TNgVPp9ISSDiX9FHE1n4mkfdd6ImV83CPl/mFiByjzF7kn1oemKLYMeFd6E/vn
	 lZdJzILBXFY4Y9eOlZqjA9nacOBRlq4H7BRrXkzGQOek9lAxWCImuGkfLili5YDDCQt+x
	 ftlsSzYICmpRVGYGcTYsBuMak8vXiP3wizcDjvhTb1ADOhFZatPaE8h8ikOkkTANPK02E
	 2gQEPdNF1o8NAyC6i5rUiMnMcwmi9h44gSxtyJPn5e3pN/SzzDMQVsUU/O3PALrVbVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 521A81F000DA;
	Fri, 18 Dec 2026 08:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581793;
	bh=VtpWkvcf6j8vCQMUj/VgdFcCyZ52b4AB/mHAaFFtSSk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aMVh2sLiOuUbKH3EuPtADZ8cXKh5+jO7AZweyJ8DDuaDfsgMTjK3XmM/y+rLFzPG6
	 HBBeT94U+UjmFFFVKcxvAOrrTvaYN/JMNY9PBCha2+SS6XPK723NujdSraCYfZQert
	 5pJNINwwt7fkUSj5HNuWtrWvqfpk09IIat3OSnXbP1sdELO+X7NL5Ulu/cS7E9UDnM
	 VbnEO50fjwyLwCurswjoJxBtVXgfFKj72c7Gq1NE+3PWW6t4a8JP5yY40DY6H/EXiN
	 xkqW9EzQKB61wWiqvb9jXtAaAca2HVts4fEddMZQoYR11H+/i9B/wHKEvlRakcWrRX
	 IMJphnebxhwOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CDDAE496B5;
	Fri, 18 Dec 2026 08:16:31 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 09:16:27 +0100
Subject: [PATCH v3 1/2] dt-bindings: remoteproc: qcom,adsp: Add MSM8937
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
Message-Id: <20261218-msm8937-adsp-v3-1-624d4f97261d@proton.me>
References: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
In-Reply-To: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581787; l=1803;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=Bl45xj5yPElEo8ym0TnBtPazHeq49anhfa1vN7vUOjY=;
 b=SLGS/90VKfLaX+JDTAlhy3UjFJlgIauJ74gBYBmNpy5miQ6Q4RnPU5jXhQ7I1hWwy8hIWAb3W
 YZvL8ZpwtsVDcdZK7lXI2JU4IC849biGKng1f4oqvEKVkOwVe3qcmet
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add a fallback compatible for MSM8937 ADSP, with
qcom,msm8937-adsp-pil falling back to qcom,msm8953-adsp-pil.
The existing CX power-domains and qcom,qmp conditionals already
match via qcom,msm8953-adsp-pil, so they need no MSM8937 entry.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 30 ++++++++++++----------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 7e8ecae8e..527bf38fe 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -15,19 +15,23 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,msm8226-adsp-pil
-      - qcom,msm8953-adsp-pil
-      - qcom,msm8974-adsp-pil
-      - qcom,msm8996-adsp-pil
-      - qcom,msm8996-slpi-pil
-      - qcom,msm8998-adsp-pas
-      - qcom,msm8998-slpi-pas
-      - qcom,sdm660-adsp-pas
-      - qcom,sdm660-cdsp-pas
-      - qcom,sdm845-adsp-pas
-      - qcom,sdm845-cdsp-pas
-      - qcom,sdm845-slpi-pas
+    oneOf:
+      - enum:
+          - qcom,msm8226-adsp-pil
+          - qcom,msm8953-adsp-pil
+          - qcom,msm8974-adsp-pil
+          - qcom,msm8996-adsp-pil
+          - qcom,msm8996-slpi-pil
+          - qcom,msm8998-adsp-pas
+          - qcom,msm8998-slpi-pas
+          - qcom,sdm660-adsp-pas
+          - qcom,sdm660-cdsp-pas
+          - qcom,sdm845-adsp-pas
+          - qcom,sdm845-cdsp-pas
+          - qcom,sdm845-slpi-pas
+      - items:
+          - const: qcom,msm8937-adsp-pil
+          - const: qcom,msm8953-adsp-pil
 
   reg:
     maxItems: 1

-- 
2.56.1


