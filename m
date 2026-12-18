Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581793;
	b=OlFhbHFeunfzjZvXyXLCORzZZq6rEj/TSOSeWD7teZzxxOEB3AsUvKN/F9qNF0T6mxKC
	 GkJzFyloYKBb7kjRIbILMR8A9kcvPKMp/0XYnTy8wohusa6ye90jf+ewkdx74IPEi59r/
	 w4iSVV3WhNFanyI1RG1+XT3PEdh3UNfE2hND64ibU9EH01UjiQOHiSvNGezcC1qh9zAJk
	 gxVyUw83+Qh94ggZPD/XHm+nTgbzMgX8Z3Y1HO7Loi7DOmOamUPz1tnuOU5P0QKJzijvM
	 wGOM+yJbJM8Yh7XqOECGAZHLH8uWg+rR03JXHzv7XeRRP/5whvLFdT6467k0zD4Q5CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581793;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EMjtjLfLU/AnyMR6OOtAtQ1KP5JkjfTvF82qdTIOySw=;
	b=qT8TzSo1PSuALzVKV1an0p7B3gy98ts3Q0IfaiWIfaJEu5maTk1JKmsPPYP6VYj9UMdE
	 MLqbBSLuqtPNUub3iujQGP4L/R9HmzO/SeWnuV7H8MuP0m6h0D+bXWpTcG94UqfKq+07P
	 6hp6Epw26Q5OWxzc8z2bfqufsQkI1fP7xkbdGpwUaAfFuDE4zIPiT8ZJxOtvmCrBTg56A
	 KYVj6mrD+lQ3DgqNtKCy0IsdEzuBDLlDbarIolQ3NfMPLVNGk4c5c1afZTGl13uZeU8+v
	 ax/B+yB1DlLlh2w73BVV0sbntc/mR0KyWkFyNuGHDQYFvs6f/TW7nZWBpwG2t/pfM4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U4Wy/MrW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0A1606A32D;
	Fri, 18 Dec 2026 08:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4Wy/MrW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797581792;
	b=NqhcFK0idbfeKSovJ1bSAThLwP7GBmBsqAXsASRMQgbJ9UCU/Kn2q9R6Bf16xHUSljNR
	 We+kQpsjqxXrw23DEbBT8rND+0Eat2woQQlW1I+L0vKs5U7AqaoBJTHilSLer0KzEFTou
	 ViBVYDrBEueqA3uUIEbs1nsmsv7L0dIy/E2dfrKhlMzXovd3oojbYCey9NiV1pYzTN/0h
	 CMmREmxGt74csiG9wP6IE0pMZRZbBqvoFy9nu3chK1djLxKbFLITQ15WDOBWmrT7T/n1t
	 fG6nx2Xg2NC69ia3ERbXd5ELuGOkVZhpVM7cpLizvCjdmysiW4uz7I9pHDRJNzLwrmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797581792;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EMjtjLfLU/AnyMR6OOtAtQ1KP5JkjfTvF82qdTIOySw=;
	b=IPgFsFIXzvyhKzMpc08v5oj2xVcW1j4sjbMDPtlfL3ymdVakFLiK06J3xv4AlORRG8Ty
	 G4LNqxTfVm6ekwDCrvi17QZdv7y3mWNAGZP5DgPLJLrH2tn64haWOp/DnnvpogCMGktx0
	 RKjomKHY0zceGz0jR/PBKJ1X2ctkVBC4pa4UdYXK30bKXjbOjCJ9W6e6mm84GEaD0cmJq
	 XG8BtrOSqG3v3e29UuQXrVpvsRwlC+siCX7p9cKMKyEUAjJzAAmCXfPi2/yNVR3wLW5cu
	 xr5hm6gmtllZckSCukKh3bv08NsRjLsv/m5X7WBb68O9A80/XyX7FGCn4bj44rdjJGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 456231F000D9;
	Fri, 18 Dec 2026 08:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581792;
	bh=EMjtjLfLU/AnyMR6OOtAtQ1KP5JkjfTvF82qdTIOySw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=U4Wy/MrW3edjFu7JhY3GpLkz0LW7hxy1EEd9CAlDFbc4wxkXvIsI1reoOQcldum7w
	 wF+23pPDbwGdy/FqogBSttObd/zcluHd0AEYkJakX1lbJyrbt5H6JWj6518OaFlr99
	 zvd6rQVogq0Vt/PA55LBKI4xIM9xgvgE+56rgowaFEK/Xk+f2azvdeos19CM2uSthE
	 clHlpaH6QZ9Gn7fxKvsIn6MVCGs6FKkCnBUM4lUoJFpv+dg+xVAuQwNx8cPGNrdD5M
	 TUMXdD5ggtib9uWFitW7Kyyjv84I7COg7CP+NtV1ONuB9ugC+HllVf3Hm3jELPhYNE
	 /X16oqo5syChw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9514D496A2;
	Fri, 18 Dec 2026 08:16:31 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v3 0/2] Add MSM8937 ADSP/LPASS remoteproc and APR support
Date: Fri, 18 Dec 2026 09:16:26 +0100
Message-Id: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WN0Q6CIBhGX8VxHc0fSKGr3qN1gfKbtCkOjNWc7
 x7YjWvr8mzfOd9CAnqLgZyLhXiMNlg3JuCHgrS9Hu9IrUlMWMkqYAB0CINUvKbahIm2XBqhBEf
 dnUhSJo+dfW256+3L4dk8sJ1zIy96G2bn39tfhLz7k45AS1pXCniphVSmu0zezW48DkhyOrK9z
 H5klmTUlUTJZSME7OV1XT+Fhvru9wAAAA==
X-Change-ID: 20261211-msm8937-adsp-c38d4943eaf5
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797581787; l=1440;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=TNBM/JMYHDNdpHRTHq5Ts7rfAYIYgfcfGmZnSw5sTS8=;
 b=Im97PiZbFkeAgqFAkqBTcoARLp7DeUvriQBQ12gD6OZXJ3svARislRCkvO03U/oSEJYmpSZCK
 nSZLxL43Me5A2QyzyIkbdGN/qwlmlXwftEcMH4UbvoKioEN96rREkWq
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

Add remoteproc and APR support for the ADSP/LPASS Hexagon core on
MSM8937. The node is left disabled for boards to enable.

---
Changes in v3:
- Address Krzysztof Kozlowski review feedback: use a fallback
  compatible, with qcom,msm8937-adsp-pil falling back to
  qcom,msm8953-adsp-pil in the binding and in the DTS node, instead
  of adding a standalone qcom,msm8937-adsp-pil compatible.
- Drop the remoteproc qcom_q6v5_pas driver patch, as the existing
  qcom,msm8953-adsp-pil driver entry matches via the fallback
  compatible.
- Link to v2: https://patch.msgid.link/20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me

Changes in v2:
- Fix lpass reg size to 0x4040 (Konrad Dybcio)
- Put interrupt-names one per line (Konrad Dybcio)
- Use RPMPD_VDDCX
- Shorten commit messages (Konrad Dybcio)
- Link to v1: https://patch.msgid.link/20261211-msm8937-adsp-v1-0-769130a489df@proton.me

---
Devon Openheim (2):
      dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP compatible
      arm64: dts: qcom: msm8937: Add ADSP remoteproc and APR nodes

 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |  30 +++---
 arch/arm64/boot/dts/qcom/msm8937.dtsi              | 113 +++++++++++++++++++++
 2 files changed, 130 insertions(+), 13 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-msm8937-adsp-c38d4943eaf5

Best regards,
--  
Devon Openheim <devopenm@proton.me>


