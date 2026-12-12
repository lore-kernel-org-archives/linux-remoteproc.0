Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797059161;
	b=k+o9lJZQ4JOK9g/k698NMeatVDsclXhiTMFoKKS8oyH1gAP9p2SFtZMR6xw+SKWVRQyz
	 mGTzBWgmx31fcvAvhf5vGXaGZbwIy6v6/l5vTf3r3MT+3/u+ZPpZbmrKW2h+JEteFojJN
	 lhKwK+/jDqCj44ltrU068UFRw6RsRL7/RTqDO0+kDociHUCQUVP0dNLle/Ki0EGhmi5QI
	 c3YCwP4/ucpsvzur+X9f5eJ10xdDUlm/iEYK/FKuWKKtNzVERswbvp/e2YF6XDVD69Tix
	 eFRViJoOFY7IqPykDiVdpVC2dG70Tm7VMHHUsLdtOdXUWPupmUfFv8e8xR3IB8F2v4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059161;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=anJTZ7uRBhC2GSM7ozYVclMpDpf4aeLBDEKbbOcpBGs=;
	b=1evxSgK1Pm8xtvZbyMbfyPl7BQNv7LQI4cInMFq19z064o+IkAQCsO9xCM/vcUftBEt+
	 +tbzq53Jjb1LSWniaOZ5zr04lVtzo5C9jPFHkt+PpM253oKNMpIGKr79W4LCXw/NU5St/
	 LIurVJoQTnVrmxSRCB9kmhRCWUbpfY78gCdm1F7Ipj15icRqvJ2Ptl6VycHiOallAlRIj
	 xoOo2Kym8hr5LhJtr0xqCiJd/xUshU4wuj/P+0JdP9/ys+eO6FM7ZivahztlMLn7RxeNS
	 VQ4OTEKiAdJNQm4poaSH7+QBYMxApiHdWcVlaNNEgVRo2h1NJ31V5jSJyawKWKWvEEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKnkjMgL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A73606A31A;
	Sat, 12 Dec 2026 07:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKnkjMgL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797059161;
	b=Tn60dCZOxblVhg/MiqclLLEg36xgfVZqBaN1nPfotq0FvjYNgy/njsYEa2YrNRhyqzBU
	 woyHRuViWKWPbP3QwHH3X8Z9Kb6PWZACrZ/KluJpWVN7Dc5ygOqb9r2i7MduofJMo5UAs
	 CDko15UFpGors1c3Re9xDkQMSh0SjRCkUrlHTU7VYsyhQAXCQYprLFbwzr9dcArBpFRfb
	 NhQROeOdH6z/JCNeZONWdcy1tez8Z9NykThvTzsXnEPPXq5jBsFbKGQVRssnGhazLY1Hg
	 Wb5m3NivWq+5rkt4Vj1O7fAVr9PaT0kSbKpORt537QosnDHWrb2fTLDj7kXus3zZqtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797059161;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=anJTZ7uRBhC2GSM7ozYVclMpDpf4aeLBDEKbbOcpBGs=;
	b=PdQuElWA+U11MJjKgavxvpbMAP56MSN674Ur7bKWeet+3StoKbcElgcPsoz6kcTYtWKe
	 +5+U24Y0dxoRYMxGORDhvOXe8hsX5n60f+GlRrHZMJzq+87Z32rXt6ma5sARQgKM4Fasa
	 jKaMQA0JNXH1z/UrSk2qoCu70LduAmc1cH5qKyGAmD+EnAwFrvjm925e0YBLCyE73Teiq
	 IZ4bMyTW9cbDZ5eYkHIobFf28aYNZa6SCobzvNO3+FagKnvPIGq1xlYaNZeyqdCMiXfjz
	 qR563PI9P/x/OWxB7tFpHqHUH/2Ka5KtEe0ew+MVLWLY1eCbQdfTzZ6dKwN8ebThxDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B313F1F00936;
	Sat, 12 Dec 2026 07:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059161;
	bh=anJTZ7uRBhC2GSM7ozYVclMpDpf4aeLBDEKbbOcpBGs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IKnkjMgLLZEcX8bo4+eE1alhtggmP/D6gUhBHcTI7z/+Nt9KCzRoH3z+FrfHgl3de
	 IUr/8m1jeCw369OxOOICzgjcUGu+eUpXdn32ApCCod+Ie7XhRDLlzYQaNPmQmfINDw
	 TWNGvz2HphbTN7x8NDttvbctB3VuKqfhpZVgRuBqoFc4RldW+L+CmiE7H8NrW7WnWa
	 P0yhaLtIv/ecsKu700PJemHSeSfQQkGSgzgGNHiOfd3i0Z9rp7fRPvmDQiRxCHq04P
	 Hi74lOs4g3O0SRrQkje4pNds7Rg1YL3a/dtg5AwDGNMpcCpWlTXwu5dejIhI8giTtj
	 5j+B/ShBNoiRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1027352D00;
	Sat, 12 Dec 2026 07:06:00 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH v2 0/3] Add MSM8937 ADSP/LPASS remoteproc and APR support
Date: Sat, 12 Dec 2026 08:05:58 +0100
Message-Id: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3dziXAtLY3PdxJTiAt1kY4sUE0sT49TENFMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loA5pJIL3AAAAA=
X-Change-ID: 20261211-msm8937-adsp-c38d4943eaf5
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797059158; l=1039;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=iYQFJINDTJzFM/jjpi+ZcjVgXWFHTnpZKmOq4v154bE=;
 b=sIvR28xoXrxCdlYN7EL/dAB0U15vCbUSzBgCHjlITh0PgbcWG8oZ9O3fYyepLIWKmIYkhwwdX
 WTL6SoFm0r2CAqHCyEXaUC0kYverDhQb0uW9rUDxp2DGM3af5kjVzF3
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

Add remoteproc and APR support for the ADSP/LPASS Hexagon core on
MSM8937. The node is left disabled for boards to enable.

---
Changes in v2:
- Fix lpass reg size to 0x4040 (Konrad Dybcio)
- Put interrupt-names one per line (Konrad Dybcio)
- Use RPMPD_VDDCX
- Shorten commit messages (Konrad Dybcio)
- Link to v1: https://lore.kernel.org/r/20261211-msm8937-adsp-v1-0-769130a489df@proton.me

---
Devon Openheim (3):
      dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP compatible
      remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP compatible
      arm64: dts: qcom: msm8937: Add ADSP remoteproc and APR nodes

 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |   3 +
 arch/arm64/boot/dts/qcom/msm8937.dtsi              | 113 +++++++++++++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c                 |   1 +
 3 files changed, 117 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-msm8937-adsp-c38d4943eaf5

Best regards,
--  
Devon Openheim <devopenm@proton.me>


