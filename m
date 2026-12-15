Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360140;
	b=r5IQr1j4Ailu74gtDUwms/kIRqocIBwi4V6sX6N9Q7gJq3yv7sxPIunSg3iDWqgFHtyZ
	 wbNoiMTrN+RLNL8WUsoFbWQOnLRMvQDSQQiBbgEITeIuo1RboYPQNhK3BzPSe605P2Dwf
	 /T1a1Gc6O3PuE+CShYHP+LlaUX1OZsZrU3oUoPklBKps732iXadpIzQQLYRwbOW7hRbcn
	 sXIlqmHFznKrEVf5ubNtJpTeEKVf7AH8zIU6qrc0jzFAVD2E9lAhqw2KPoINsX4P95z/g
	 yMTdLk0bqVBtY3JkDqYFRD+z2A58eYWJRtWE1WtHQQRuBnNuRnT9l1gvX3J3Z/cEJOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360140;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fu+i9B8I7C0Ojy1aauYY59ocTQoAfS2CTafBu4GXbrY=;
	b=V+2/GaVFdJel3GYL8pe/yuOeg01NuYiRom/QlBuHZJccwi7u2GRi6hWBOzMuPtSZMdD2
	 lYX9mlS9hLZfj1YtPZaZyVO0o0HQbEw3prLTip0MWsd761qJGBVkH5zeHoNY56bnFHNv3
	 7NIs33t7o8RtTu0KmWU4C2D68Siti5pVWkcaU3AuHlhK6LmVviV1Wei+nBRf5UBx5dHFT
	 PuQorobVRnPA/oc41DhO8BPNxrr3Y0HQkV4VLtbOcScnI4/aPID5CS0axF5shwDiY7DnA
	 cch3zf7QnkZbVxYltzFqYcdDN61j1k24wXczD+RpgPCFuf5q3zKA7a1azwjnIAFDKlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezRPtyWk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E29606A337;
	Tue, 15 Dec 2026 18:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezRPtyWk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797360140;
	b=qTIo0HPyiq3vehgks7DiefiqvJl80i42dB5yxFpBdmvK6zpp3w38l1ik+HF/q15tbwEi
	 NIjv9mQtXtkI+kG4z9BznIgo2e4QkfwRQX5QTDbyi53E8yfOl9tACkQ3eOzpF0hPjUhRQ
	 H3gj3MI3WTJz0iHv4P4Cy1emp8nKBd2sGT+OdkH1mooGeOn52EyJEsCXD3NALwB/5yTvz
	 L5EA4DFWp86mYSPntNhfAgF4dCsaxrBrDEwwkfgiaR47ynl84QelnWQsRo233ogm/glb0
	 RpmDTmBd7fCfUfYHYhy5PgZbckRhQonSSWKdvIXh2+bYsidwTUJI1foElYDamRaBo9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797360140;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fu+i9B8I7C0Ojy1aauYY59ocTQoAfS2CTafBu4GXbrY=;
	b=0i1y5sU58EC5g0S3HCfJzWKkdiilu2MhRLGHnGm3fMRffYob8Obpt41pLVf2hZKvKENT
	 FA694gpTG7zMFWHm/YGqdSDG/YNaKok1rEjJX1Xo1wB9vINaqViA98C4IAJ9PIuXAMWrx
	 onTM99u2nn/c7VauuhBEP1qQOXW1T6E4J808P3Gf5GTNR23Z6hSp3biBOK8Pv8klEYLYs
	 W0C/Z8gYq/PlU9sHw6qHHCTyU1XOI7380xmU63s2EpOI4pkGzFEXrIaMueyFqwmsI0c3p
	 GAjz3cH1L6L7mNlW9SsJL45or56zdYkFcpyIyBmnyf84l1Denvxzh92MMkx7bDMmvhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EFE471F01566;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360140;
	bh=fu+i9B8I7C0Ojy1aauYY59ocTQoAfS2CTafBu4GXbrY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ezRPtyWkWL6siG8NIuKxpHV2msXK6uSLjQm+a1mOxipoNwr3jq5D3SXHhXmdlRhbW
	 t74AARVnxSQoYdYTi6Q5ZG5SKoTZEt2DAc25mQ5+3NfD4b52s3AK2/jGRgkBOja9lv
	 HoaXhmbAVfRz5nkAivYoDhG0B9L7W8VaOwZx+4UFjcyo2usPv9rcfFHk+zSrmoY15S
	 KY+Hb1fonKi9KyRdPq+U9Uhj+LpTo8DDJb31Pfh3vXbqS5CUk8PLOxCTuKA6GSxOZU
	 HEWvPZPKlEb4aZdJQ0r1emek/zsi62Y5df900Aw9G5eEakEtt2ixqwKUBoLnIhP/lO
	 5ZdtOqX9TKGsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BDCF542F0;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 15 Dec 2026 21:41:43 +0300
Subject: [PATCH v10 3/5] dt-bindings: remoteproc: qcom: adsp: Add MSM8952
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
Message-Id: <20261215-msm8952-initial-support-v10-3-47ac8807958b@mainlining.org>
References: <20261215-msm8952-initial-support-v10-0-47ac8807958b@mainlining.org>
In-Reply-To: <20261215-msm8952-initial-support-v10-0-47ac8807958b@mainlining.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797360131; l=1785;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=wpqVMr5fwe5Z16ddkZnbACKFNbo/0MVtRLCZxMsU+yE=;
 b=UC5q623E6i5RolIIFlwcUWfUzY/JAsms8PxLkGIezPJZz7vfSzKGJSUgX1nq7M0PG+RMUKOIM
 WL+WzAO/Fn2A7cYDvgYKurAE3cBIxWeG5MqkhIWQfax4JFWAyz4Sp/T
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the ADSP remoteproc found on the MSM8952.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  | 33 +++++++++++++---------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
index 6cac1f77993b..4398e808b908 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,adsp.yaml
@@ -15,20 +15,25 @@ description:
 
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
-      - qcom,sdm670-adsp-pas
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
+          - qcom,sdm670-adsp-pas
+          - qcom,sdm845-adsp-pas
+          - qcom,sdm845-cdsp-pas
+          - qcom,sdm845-slpi-pas
+      - items:
+          - enum:
+              - qcom,msm8952-adsp-pil
+          - const: qcom,msm8996-adsp-pil
 
   reg:
     maxItems: 1

-- 
2.56.1


