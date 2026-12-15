Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360141;
	b=L+wB2rONcBMEx3BxOB0LNH4FOwPoqNewHDZ+s84nz4Bnz+bwdWySr7bdvqjkzCkrudWv
	 CJVJrOn+duQg66BFtUoryAqoqdraNkVAOPhemFtn6VAQlywE+kWynTNYxPIu/lJPMDzXP
	 2U3IMt9rAL6gcDLtyeahiYNA1QS/qODUE3zz02MH3vHsuKPsZTLP0YQZWuY5W2sPp9S1d
	 CKfs3xP2D4l8lKP+Rvj1Q+dkkj+D6j09/ROwV7UlxQI/Sauz9aCHfhU7PFZ1rh+TSx8Ex
	 jrpBNCtNB9pIdwYH2UJzL9KoJZtSITYUJsAMaAPM9h3amOxuJhHfWYsVk/oKyvujFYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360141;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4Uhjs/hrwye1aJ+wAqEcZH1U19fjRRGhaFQzMr2cQiM=;
	b=wrKi/tN/H8eS9uGgWv5Pgi3iawzxqRgljhvKTNj5M4vJ0ON4GSgvVgGXZkIGysIaSObO
	 khoi9e45etsKxKHdkT6LyTfPICnWLuOepYpA379ULp8Q2neRmyEPoDAZrxZdqefOulscp
	 nqPiTGf6naDh0WUnJuh/SvqBaSvV+1OTaSahSIrqlVCKcYFf8Gp2KOwX+adazsu2ymixY
	 xmj080bgQtae0jlEoua3NX9plVnyJnMlaJ24DI3Dgl86TKBY1lkqiDUHinWcHZvMhjERA
	 8pkaUVWaNPNx3q7YTvb7CToCNC+PJP5QpCLzUvZWqGTvERlbKs73q8V8WIm7w1hMJaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsLvzWgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD39606A338;
	Tue, 15 Dec 2026 18:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsLvzWgA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797360141;
	b=hh7ExwIB/GEq7hrENffmnC/sW7P9e6CJcsz8Sfs+t8OxO3MNduw9U8UX52tihwblG3vW
	 KdgUdVW8emHDepbVyzVuqrB4qIFclvZ6F4OaakXSLaJ4ls5lBR7fFXcbaGfjXwq2H2xEg
	 wixvW0W1BW9xdVtgHCNqaK5Nr4QZYoQnfm27KJD1o//Avct3bhaXtgGYfJyIba7TcW06P
	 pEFCA6yBZZCpCypPuNpnJC2q5pXFhBlxSu2ZOGItKW4UP6ezYYAHrbpZrG5z9zadt2BrK
	 6V3BtiOYgop1ucydV26vKWuqhrJ9Mup75Zru1SovUXTUdiovHJlXGXkspqyH5q2xxEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797360141;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4Uhjs/hrwye1aJ+wAqEcZH1U19fjRRGhaFQzMr2cQiM=;
	b=Z4di8P+KHWZsSIJ1mpC2VYiBoC2O/JNdt8IuSxhb036NfhGMjQelP9BBPvRD5sHklP2e
	 hPKSbPiUxhveW3WBrIRbDkfV24w7OymkTlJwsQmxGrlPeIoh5TNRfkLs/H6MkeoYwL8I0
	 CESnrFE0k4Zs8dQ4x9SpY8ZW/m9OTz8nRy2lI42oOCRs9xuGGZcFbx31HpHHTRSoiIhRl
	 5ak3TRkgI1BlI3DCBlxLXd/7700/8+V18qSHR12PaVnmRlsB6GpAfqTVnxaLm5yfGSSog
	 mlMl8vYX7yEcYdpotGEmVFGdpdw53OfT+7oFDk4O1bHHRn/l40qCDBqhWCu/BVP7R5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BBA0B1F01565;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360141;
	bh=4Uhjs/hrwye1aJ+wAqEcZH1U19fjRRGhaFQzMr2cQiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IsLvzWgABQ/u5NK/vdx70TJpqE5H5DmGy+knm6nq+LVWMjQBLrLRyngytClVoq+c2
	 +1wIQtJQ8ORST6AKYglMVGqR2hFiyk2ZVC7HO/aRo7sAj26/KCqHl7wTNYqXt6E+ux
	 HVf6HegVe3QFjHM0lUPRsfP6iddRE/b3/tLRPb11z2aKaIuYSEe4MXxiPDmYS41EUL
	 zgS8nORWLaDWY8XD9WvoaVjoJV0Vv9rQ/3mVHydvMWWTLT85W2eEg3ayKTqLVM5qaM
	 FrQPXsWzbSAxieELWPe/mZbsTf67Fm8u+LXcRXmKX/6qPT/DKa2OnBfGqJ+3Mnv5bD
	 CNVcGgw6VFJpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48B46542EC;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 15 Dec 2026 21:41:42 +0300
Subject: [PATCH v10 2/5] dt-bindings: clock: qcom,a53pll: Add MSM8952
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
Message-Id: <20261215-msm8952-initial-support-v10-2-47ac8807958b@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797360131; l=1455;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=ZxzVc819a1JakrVgnSnjMRnsK86k0KqpBEnwlvVkoLc=;
 b=s9coFDSd0tZaHB/dDAcxE0iALcCqzkLBeEwK/v+oVZE5DCUDil3bMu56jnOKrq0nhihtQsgwU
 m6YWhpXD0plDTwTDHvx3heJv9IofHvho6ejZL7PaWppENo+EBNoVIxC
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the a53pll found on MSM8952.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 .../devicetree/bindings/clock/qcom,a53pll.yaml     | 25 +++++++++++++---------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml b/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml
index 1eec77e75a0a..4abfaa24bc71 100644
--- a/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,a53pll.yaml
@@ -15,16 +15,21 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,ipq5018-a53pll
-      - qcom,ipq5210-a53pll
-      - qcom,ipq5332-a53pll
-      - qcom,ipq6018-a53pll
-      - qcom,ipq8074-a53pll
-      - qcom,ipq9574-a73pll
-      - qcom,msm8226-a7pll
-      - qcom,msm8916-a53pll
-      - qcom,msm8939-a53pll
+    oneOf:
+      - enum:
+          - qcom,ipq5018-a53pll
+          - qcom,ipq5210-a53pll
+          - qcom,ipq5332-a53pll
+          - qcom,ipq6018-a53pll
+          - qcom,ipq8074-a53pll
+          - qcom,ipq9574-a73pll
+          - qcom,msm8226-a7pll
+          - qcom,msm8916-a53pll
+          - qcom,msm8939-a53pll
+      - items:
+          - enum:
+              - qcom,msm8952-a53pll
+          - const: qcom,msm8939-a53pll
 
   reg:
     maxItems: 1

-- 
2.56.1


