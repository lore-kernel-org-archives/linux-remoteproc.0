Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360140;
	b=AIvmer4lMeoNBYkj78YKyGE0qz5Atp8rbOBPHU5aNpQ/NH+6kAfsIQRiT3cKddlDdFRi
	 H3tfT8Ay5rwBffXLdyWfz8UzVwWhgLyCENzEzU66ZEwJRzDU1VqY5/SUxAwXoddA68yT+
	 OGtpD/xlrus2se85izpSbPAPRf2aycwIK2lT3g3Zm3jZGwS3LfWgeOglf6i/S0IP8iUUT
	 OJMX1SykgzFqY8cys6jXOI6NQyB3JtPE0/DRofOuJ4Et4Ktr0LFwvkT+bBXdDT+tmlCtp
	 ki43/AwKWbB8eN5vGLM3JExkj64iiSz99jqe/rlauYvI8kdEj+iW+XIMQeANrjYCbbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360140;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tiTRNn7H1EPm+ZEH/Wh+4fPBKtmbOXjSz3DwI7DKQB8=;
	b=kMoLAqrh3mb4u2gjsji0+pNDa3Qc5htJkQKj6XtfPrFnmMjI/OvY/m5IVpClxTTG9UE6
	 nyjRS9dlpH1bsp65oOrMIMHgSqs8EUcSUNwSegmV//ktrwdD4O7gcnWDyjJr19b5htVtN
	 XWGTvzxTwKjzvVrqR4xoCXT1s77v0isj32UqOA5lhbweMU0BP7Rv135ZZiUMex5tuYdXg
	 Pjx8uJ2JEb4e5o45scMRfHnssu+fALLx93ayREjI56SrB6I7tzEH0Gq8j6DICkHZnEooU
	 jG0fzC6JBPwl1Oh+ghYshHEEPz7z0iR6QIdBD6ozxi7rKiYV9ZhPgfdF5qBkBQ07JYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVIKXyEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6131B606A31D;
	Tue, 15 Dec 2026 18:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVIKXyEf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797360140;
	b=FNzZD894jvOktryTFiE5Rnnu7munQIAeAMzRksIwRxGocev+f0gb2EjsI40NJMGCMXDj
	 e6J+VJwWcwTT7ypBMcp0rwvrv/gQM5BlbqaoydXNwv9GmJC/qpN3/cwtNKb0SUATGKIyb
	 n6/mvjWN4cale8GjPO44DHaJ45NqrEk/mN1vii3ICa7wq/3lsZ9qLgsBpGw19vP8kRBg6
	 WuUUyfc/IqQFvGqQY2Tc4OS3UsDX+RK8mT/r2FIImj+TEDfV6g1zt+3679WwlfReLlF0M
	 HvKk08+0J2eBG1nnZyNIXFL8YiEN+imKnbb9cNV6lEAxibFUSSJ6moXHA/2AvyyAuWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797360140;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tiTRNn7H1EPm+ZEH/Wh+4fPBKtmbOXjSz3DwI7DKQB8=;
	b=ZkT43Oc24t1rImtjwfORUy49me643JPdvYmjvHhG0x8kmcALSdsPr2Lf+CIM38VbbQGT
	 j7hvsIBTPUxTcKqeLvuxN4YeZL80fg1VEGV4/LyKa2gNSeoijo3260z6m+yue3lPCcbf5
	 ST+skDBaMtrmAPzyMVErhfptRUiscN4Vrv/cACoUpNl319kLL5C3Wu5N9UynPSQHdr+Qr
	 uXB7kS/crvYvWeeZBOGm7Fa4FeKxtP6pinTqu4lFkcToargep3pUiw8FqgY70HXA7NEXi
	 VTOYpXfn8uNP+LmeCQ1vvnFTBFlkVxmBdf8zp+iDlpDmU5kwS1OLFxjM+dxirN0xDcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 882E41F01564;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360140;
	bh=tiTRNn7H1EPm+ZEH/Wh+4fPBKtmbOXjSz3DwI7DKQB8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XVIKXyEfajkZCaJZHXWhD3bW+uudK369zmOOVufQGoW4bUTnWnT7MLCEyB01CVcdf
	 ARqyTjdALXW5TtKQj5Crz9u9+pu4f4wTPUhtgURGiaxYlqgNCpYxoVGwBI+O1s9Q0Q
	 btbw85egIY7Eu41qDArsqmEJjK7dh3RypTiNskQM7empViq7m9myo/xqT+5LT8+aQc
	 /SrG0klckr1/72yzDfWgqc9boHvCsKKMKx9WWrVQ7+nJaxGxTyAhchxEipMCZterLh
	 CCwvc/IjYiGL74MUA6GymLZmCEZZzx8ReO2B9jTrixcxDEKtqwiFVHby7m438wtfn/
	 PlNmwKFrLDy0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 133DF542EB;
	Tue, 15 Dec 2026 18:42:19 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 15 Dec 2026 21:41:41 +0300
Subject: [PATCH v10 1/5] dt-bindings: sram: qcom,imem: Document MSM8952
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
Message-Id: <20261215-msm8952-initial-support-v10-1-47ac8807958b@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797360131; l=823;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=39+Gp9Wq/qJwvR2dbrfdueZKHfkC3tilUc4B/XR/HF8=;
 b=DYgTH1MeJjpf4trQz5cFVdu1cO5frgOzKzMg4J492jMKIiEixtLufRTv8y2VQ7QJzlRFBbet3
 e3CvTeo4eAJDFbVA67ED9NnaV26Qj6LgSYLCbx5Gn2KgDRXDquP2FuA
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Document the IMEM block found on the MSM8952.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 Documentation/devicetree/bindings/sram/qcom,imem.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
index 2f120376a8f4..5d7b226cc587 100644
--- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
+++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,apq8064-imem
           - qcom,msm8226-imem
+          - qcom,msm8952-imem
           - qcom,msm8974-imem
           - qcom,msm8976-imem
           - qcom,qcs404-imem

-- 
2.56.1


