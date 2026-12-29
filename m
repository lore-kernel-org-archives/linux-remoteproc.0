Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507922;
	b=jk9UbLacqMo2ryArjAubmj9NIgIg1JHpB6nHIM+7yJ4IOpHJLhquzX2lr8Je9dXKHki4
	 2bLiki0MqXcHcvSpvKKk/yyPTu3xkxt2DdykppzfTafUfOZJ68RI0WAz8Lrfl34paJREJ
	 Q8kl9Ho+5rq+XCXaE7g+wjaTJAVZrmZU2AGHzuWI+V66iAoUnKQMGQ8Qeqv2F2Mf8OKWe
	 jMMiCli3pD9g6u8+3RfqQKT41v7LDC3NFfzZd7A4OySiO1UaGAljzylN5Uojm1PAvhf0Y
	 Lv5eR9nLpUaBSVDUkSX0LzMVPxLnyNXN1JMb5d2JvC8uuz7UyswxKAHBmVIYfR7zqPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
	b=BK84UaYnbLrL0jYT1rKeeAg3eZnZxYsCjGq10LfwVIONr+xSq9INeC0BoOmO2JJoIbCk
	 ucqAB2xG0ZEMbmW7W5UgLvMQwNIT207Gkaetij5d/wO/NmQdD6ZZygVilaSBT3BZB07Wf
	 deTaqoOBBgmQ9uXXf8TY/lJijHRpe4j3lgpGYOilnVFbLNgzBdu95p1an/Di4pp7BctRl
	 Gj6n8UTKMjZkgDpIuLLguG5n5154rvuFdUfHrOiOUrV4iQjfV35h4CZ5dioGVdWcD0/mE
	 5c8b1/7ZUfWccIppv0muJqimxhoDMxaPg77JXbo2m7yLXFlZICccEA7+sjI2m/qqtXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2hxdx9+;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C5E606A335
	for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 01:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C5E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2hxdx9+
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2da990424so183086b3a.3
        for <linux-remoteproc@vger.kernel.org>; Mon, 28 Dec 2026 17:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507921; x=1799112721; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=y2hxdx9+TFeC4QPTDPikajPsZk0oR26BJvJtzLqJG9MxQGY8HLTg4iseFACXBz5NHX
         PJtsVyoi9eNGk//KcQ3q0Nbwiv5PD9nXvJ02DGLNAQJ6EnD+SLdYawb7L6V7TOruWcmB
         rdK93bjJRm6V5KLXMk+XHJFLJ7mA+6F08LUzxDteuL/KXWRYwq7euY1+PofnNOAO312q
         qyiV3oMJHfqgxo4rEwUhrndCYPCHREDe3anGO7IOQw25EM/smraD6IxfuC5R7LqfszZh
         7BAMZDfYAYkabP8hCCQXtxToutRh/ZjIVQeCKR07DexkWbXTA4S0kdWRlpFt6fXIXe6J
         IE4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507921; x=1799112721;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
        b=Sf77ZGAh1nk1aeT0EI5wZcwlc9WoYqbC1KkUpXXnld0MtFLX0or/w8j+SGZK+yQlNl
         4w5nwD8BeaB4n2lfRrgu5mU4npEITLw9Q5RsV2UIRpX6c00HaZ6+fGYrX7FDCDEo16uI
         uJTHFbtg69zP9HH2mN9SIH37qtX5s2/zC1Gve4LA123cTCPSOLxFbPgRGhHgDTw0PVAW
         8mTkFtZ2NCzcAEBdKw7mbzYZY/guqz2eyy8+EV+3wM0s56Ll8+gEJLa1U6Uq2aWWaeWz
         afe3SIvcKcFMsmMhDKZ2OKAXvfuc850ccdHuJefQ8bEO2ut9l6ElPrUcNSctLCVMpr9I
         0+IQ==
X-Forwarded-Encrypted: i=1; AL+hErEKfPTQsrj6mxu4EVONZ11eNiXt5INiMILaHL+QxrZa/zoODNdbsS/HxDlArbuZSwcTxoZl6zEF/MbGP97nDmOX@vger.kernel.org
X-Gm-Message-State: AB4q+uHGmU1CLQwXmkTga3DQbQqmRAUsmsj9o2ub537bd/iQ4HDaaGaU
	9x9TIuF0EgNTdSDu0GwrgrtI6k1Xdpr0l91+RTWfudzEvRHJEq2ufPxg
X-Gm-Gg: AZFdTZchLPHJnEYSrGGPNIPHYBfIl8+DhHSIQyjGF7e4q331svp/42OhGcZj7QHBlwf
	MTCUJ6VXBD23hX6t4l7WT0bTQGFW4EFXYqWH+Eiqiwz6hFMhQD75HoZ3PgI1gT3FyKX2ZZExLnv
	AiR8lAEbDiO+ltsn3ip9/G3o7kfZVQoS/0s9mtAp8kMtOo3blpKRFi5ThHfKDHOJQLouHFCG651
	Fv7K6vEG7bpGaHGZitJF2Qn1rNE8+76/MqNitqK6SAaxZ46bsC7hdlBmMqk4+LhIkZPS/R6hjKl
	doMEHFEU0oj4wTpmCHKt7Rr0cX2wucqYR4UYLmw87KPwj/ZL9u7pkKujgyMCQLue9i5ORykWJPt
	DKr19BSn+fyxBnF7vmQ5h6b1Rwl+hAuYRCe5nSJa0Q2LvOYcYZPXoA76+acpI0PbvLruKGrprTr
	dCiXBeddybu0lcLeskLrJQa28s0BIdV/AlCufT5xojaki99kgmXm7o96pSsTq0sRLwI0ByGIGs4
	laGPTKApqya7fOkev2VWd6dP3mLr48s/0Xe1Ey0VA/HU/8OfsLwdiCuQwrIa1eL32jzkCZwJy9v
	/ASv/rUvcLQMyYoyIMSLiw0BuJUsBQOB9UNTaj74TrX517qDzVgkkABQZDw5Ed8unGprDjmo0X0
	V8bRd6lf7U51f2776MWn8W9weemN1wS130my58Oy5
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id d2e1a72fcca58-8f274c0a284mr17299596b3a.4.1798507921222;
        Mon, 28 Dec 2026 17:32:01 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm21000174b3a.56.2026.12.28.17.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:00 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH v2 0/5] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Mon, 28 Dec 2026 17:31:38 -0800
Message-Id: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAHoNM2sC/02NQQ6CMBAAv0L2bE1bCC2e/IfhUMoCayyQFomG9
 O9S9OBxksnMBgE9YYBLtoHHlQJN4w7ylIEdzNgjo3ZnkFyWQvKCObKGmTbMLNeFLkotS5Vz2P3
 ZY0evo3WrvxyezR3tkgLJGCgsk38fs1Uk79eV/91VMM5UpVE3qlN5xa+9M/Q428lBHWP8AHgRS
 cu0AAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=9fLgdlUFRqh3NlUG7Lhg4Q3IB7uuTqJpOPwAgWJFGO4=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvL1q/noJLeGyDJkVIkxphzrWXj/753mR5vK+2Vyam
 YEGS2d1lLIwiHExyIopsuxU+vw1MKPw8h3hxnUwc1iZQIYwcHEKwETCfzEy/Cu3mbWZq+XIibyF
 DtpbHuu67vgc5MfcZKx03axgEUPubYb/bnEz9k7kFr5wbtvcTKOcB/elPv7w33f1wC2Vw0r/qi8
 /4QUA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

---
Changes in v2:
- make qcom_pas_ops.get_rsc_table optional and check for it in
  qcom_pas_probe
- add a fix for commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote
  heap into remoteproc IOMMU domain")
- Link to v1: https://patch.msgid.link/20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com

To: Sumit Garg <sumit.garg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: iommu@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-remoteproc@vger.kernel.org

---
Chia-I Wu (5):
      firmware: qcom: make PAS get_rsc_table optional
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      misc: fastrpc: skip remote heap with iommu passthrough
      remoteproc: qcom_q6v5_pas: fail early without get_rsc_table
      remoteproc: qcom_q6v5_pas: get_rsc_table is optional with iommu passthrough

 drivers/firmware/qcom/qcom_pas.c           | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h           |  3 ++-
 drivers/firmware/qcom/qcom_scm.c           | 17 ++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/misc/fastrpc.c                     | 10 ++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c         | 23 +++++++++++++++++++++--
 include/linux/firmware/qcom/qcom_pas.h     |  1 +
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 8 files changed, 79 insertions(+), 7 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

