Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970131;
	b=V1dnktYVFx+A/6p1SbHFvXyn0nioj+chV5Rfg0SraQnq65GJpFwpT15vQre/5CzLAbeD
	 mNofIFi+SFyNgB6pzcjDNpcD5heLtniQ4UcWiCbVYePusEi937WZym7kTl8zd836I0qbh
	 X1kjSCa2aiEyNHkDookwED8VBC88wjflHc0ZjsH07zMX3ZUtjwSJomPV71fyZSJVT9cGc
	 HBwIlo1Y7af70/xGzymRrSZLuVCF2Tr7zoEnje+QslU3uh+rIUxS7mfC7ZOyswnzLbGCF
	 EEuiz8qanCgWPxXkNfPNeQZIE1VPEKQVoecTuJpFK6h4OmQZu9J3OQSddLYL6jV/VaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970131;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hoQgdM5xlsJQ+jNUzl9adEdLFWTgyLJdmHnunvnjd5U=;
	b=5N8HY/P2KT0CzfIVMW2A1njyGE1m2Rkx1YmJEg+RM2rTZn0m6JX+FkMEg+cC43Gk5nAp
	 9QOh22KkSl4O1wlCYDdQUKvLOHqaSyVX5OLcG7NOCev3KgTZp7BukmUCCN9eqr6Idi4aN
	 ZwjMBXwRXWfyTFM9IGXCMTSmsVA55VRr+Y/nhBzYwZbKzvDhLtuKHYFLnMS86mLC2BzHY
	 n6PayKPyhCErtSCKqP0Gp/382gmSpoW0CzTvBB2rXCfnjexvNaOdx0DBNgmlsavN2kpnd
	 nLmBbNfnkFjdy8EdRk08pEPQFpTueLEVqcR91pyEVdvRylS49qn/Et5sS/UiJT0LQNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdlEyZoO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F123C606A68C;
	Fri, 11 Dec 2026 06:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdlEyZoO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970130;
	b=bhJff0zvPqIZD0eJ7DWgSd+P4jJnroCijPscA3xuFr3eXyXrN5qfuiKmEFnXNU40k+PZ
	 5Vg/t8P+UsfzZvgdMRE8+zgsq2EFsxXfvkV6d1vd5//fJpBMYRP9vb84+KVDnTopoUxDC
	 l1Z+d+8GxhuFV7Cg/p1JGM0Mgcn65jds3EuxGaQTaE/UGmKZeK4O/jmW924BgHrweDozl
	 ea7FhL3DclsbP7jOHhwBUB8Px8lSZCcKMNvSf7MdkgKAkeRAhnHVvKN4uM6EWbBbWUdCE
	 z0tKYjbpNATgfFd5CKAl4Ex6U5PF6bf3kCsJyl8tRokkTWd3aGYioAd+Ccu+yngqe9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970130;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hoQgdM5xlsJQ+jNUzl9adEdLFWTgyLJdmHnunvnjd5U=;
	b=UtpcYs90fg4ncZMYEsRFohSZBMN4ucRSFSXsN9o1IUn2bTtGKi+6PuJjujf3kfZLdKuS
	 868NJ66ltTUCE86SlKhpAURB3AwJXuOvHr0sNEQ3kYxUEl3A+L+Fj42JVrr5NxyJUFUDZ
	 DNDvFczkaOs/LOEltImuwmSDU1s4p6ap+8n5WPrKv/RkK2NdCakWXrxQg4S+D91Ygkdab
	 8Ja3mskjXDRY1X7YdoAJQKwg5LIK3fXQVKX6zs19JloXM7yRRqAPJ3lxH40f9YRkq/BUi
	 wOys56Q7Vob1n++w1E9S/WVjO7GRsaiBq+7qSfL37YQc8w+siM3LccbOpgYSIYe6o8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A00961F00A04;
	Fri, 11 Dec 2026 06:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970130;
	bh=hoQgdM5xlsJQ+jNUzl9adEdLFWTgyLJdmHnunvnjd5U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BdlEyZoOYtMw84bLACmkTfyi2Izj8E6i/VZcER6e/92EUqF15Pxnd1C44UMLGDr1c
	 nU2jsTDZ+YPgnvW2WHun9Ejus09uAzds2ie19hLmLt2DvPhXRX1ZoCcG1zBUYIZ3wI
	 a1Qa/39ElayP1M/BT6hygSwXJOsYSshkugA3X0w60nVETomV5Ls+VkupCtechBfvtq
	 gao/v9ORKKKJQwgLdJHBo6sKKyof47G/ofS/M9UYL1rIQGxPt8h/G/sDfNhUvjDEx1
	 /cPj4Odaua7B/X9Ggy8vzec9j8jAVhgrWWqscQfCOfhx3kEGBMzU7/BXSMMfJ9//tZ
	 nfgTR/3KVK6zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1E385255F;
	Fri, 11 Dec 2026 06:22:08 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Subject: [PATCH 0/3] Add MSM8937 ADSP/LPASS remoteproc and APR support
Date: Fri, 11 Dec 2026 07:22:04 +0100
Message-Id: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQ5FMBBA4VeRWWuiLS5eRSyqHYzETzqIRLy7X
 pbf4pwLGD0hQxVd4PEgpmUOkHEEdjBzj4JcMKhE5VJJKSaeilL/hHG8CqsLl5apRtNlEJLVY0f
 nu6ubz7y3I9rt/4D7fgDNSgfXcAAAAA==
X-Change-ID: 20261211-msm8937-adsp-c38d4943eaf5
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970127; l=1629;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=+wShQdF17bnd001bSdvHpifs3qJWHEtEdhgIl6CApws=;
 b=PJVgAAgLoryOcZaz5yYGThwqG8GSZjx8/iZIMVQnLiOd2a1bmRxpFoqMCyfuKKccmhI1RBffO
 S0lV4wfpXv+A3DXmBw6XVpJPBubQ8phdNhRd16mHmPbykoDwaSFj6T+
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me

This series adds remoteproc and APR (audio) support for the ADSP/LPASS
Hexagon core on MSM8937, modelled on the existing MSM8953 support:

- dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP compatible
  (qcom,msm8937-adsp-pil, with CX power domain and no QMP, as on
  MSM8953/MSM8996)
- remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP compatible
  (reusing msm8996_adsp_resource: same PAS ID, SMEM crash reason,
  CX proxy power domain and adsp.mdt firmware naming)
- arm64: dts: qcom: msm8937: Add ADSP remoteproc and APR nodes
  (lpass remoteproc with SMD edge and APR services q6core, q6afe,
  q6asm and q6adm; left disabled at the SoC level for boards to
  enable alongside adsp_mem and board-specific MI2S/sound wiring,
  e.g. Motorola Moto G5S (msm8937-motorola-montana))

Validated with dt_binding_check (remoteproc/qcom,adsp.yaml),
CHECK_DTBS=y (qcom/msm8937-xiaomi-land.dtb, zero schema warnings),
and a W=1 arm64 LLVM build of drivers/remoteproc/qcom_q6v5_pas.o.

---
Devon Openheim (3):
      dt-bindings: remoteproc: qcom,adsp: Add MSM8937 ADSP compatible
      remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP compatible
      arm64: dts: qcom: msm8937: Add ADSP remoteproc and APR nodes

 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |   3 +
 arch/arm64/boot/dts/qcom/msm8937.dtsi              | 110 +++++++++++++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c                 |   1 +
 3 files changed, 114 insertions(+)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261211-msm8937-adsp-c38d4943eaf5

Best regards,
--  
Devon Openheim <devopenm@proton.me>


