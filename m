Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144313;
	b=L6/RmoRgBWl5utfJzqpVa7MKH0c18PjLTm9rAzH5oVEPAqt63YjpLi1GwgnpPbmTZ+9J
	 qVYJ3FyZpvAxvyqjkGqb5rVAZPR2QqzV/p2+Q7u4fHCujj5KTc/ket8GDEZ1IipWUxcpX
	 gUZasDtTnbeuP8/ZsSdsZ5ijdNwVGtATd+FULGvtc/AGONM+jBrLADr9ZbmB0pKxA6ABw
	 itGp2BpH6OwsJMo2vKXOpf4tANkJZkMjSoSLVib5QqDpKYOcQOWoD533lb9IqYD1HGGc3
	 sggK0Fqm5AedtZRZ2qkv+5+OreygVwh6JbXeF5Ym/XjM/TKeSIlEpL/uusujb9qUTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
	b=I87N0Qgeol95oMDH/VP3bhkylwyc9qfXhxdxOHmKC4rW5iPnGD7n9ifzgpkKifLxU4y6
	 nXJ4wMhRlzvkHxTMo2xRo9Ot6bBpRjNPDyaZ/Mdt9YAnFdjFPGgghI7QPEpd9Qj0ZcyIK
	 rCTs/vPhiSeoc+LW6ysWM0NoS8cj2qvO70+nChUWjpXreZbDvCArgk5vZgxcUOkumZjGq
	 n8rxK9BWS1VdIGCkwMlbwqj1U+st38xQCHUYSBwcEREWzP+MASgwiM4XzW2zTSng9RCWx
	 QBrktA5b8IDfw1prlgdo8xo85ycYv989F5rHnnloKvk4rXK+e3d3sg+zZ520YFn24gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnNNc8F1;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE984606A320
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 20:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE984606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DnNNc8F1
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f715e64388so20586175ad.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 12:31:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144312; x=1798749112; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=DnNNc8F1VJhNE7VEf3RmYQBe+geEO2Zkr9oDy9T5+YcsViS5mZb/nD5ewu36hn53l+
         ehET2LaK6MKA29UZNd4X2YB7YqaeSf3pbWYRWI/Au7H6HStw/Zur58kGcocwtMow/fBE
         35hPVUdaZQ2LsllbJGx5tenFsbuf4AXqyepcwpO8E3ULSM/n5FnA5dOv9kuglq1v0TjS
         38ZUBxvvHEwd3hdUh9M/kjUy7Nanwh3TEo+msscLF7FGgXk0rs70avnG3968WfrY1aA5
         2C0VjbytqHvxoNhjQV7naPrIO3fsI0G3odbHOD/mO6pbPmaTZLVQmT0Hdr0P26h4vxUF
         dGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144312; x=1798749112;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1FP/ipJu0lYQCtKuuisE53i+zq95Knn0ppZNgufgpnw=;
        b=rO8CZnb/0I6QhpS2SfukmcrHLKwbh6d649onoG4dx79uPU/JkWVqVyWaXIT37TM/qk
         TkEH8BqLeNVEQpZPYDltvYcLN3kMIdCQOfGs5z9TM+u2S/DLeorCRLNKx6Gazd1s5wW6
         iQft6Of8oY17qWTIp4fp9iLwRPDxvZJu+wFhSlhvj9dzLLH88cnashKSQM9KISKK05MT
         k2uWUj0BuYd3cRzBsrKbsAp09zZ12AAUHoX6oqF+ymWYpsa/xmJLtyhqOUSfZdHNEd+k
         znKVIE3IA6i3NXK/SPY1oJPrPUaVsQHYGXtjuVTN2jCwXvh5OPA1QBlC+ETO6fi5S8OX
         1hMQ==
X-Forwarded-Encrypted: i=1; AL+hErFAy7QMqJW5fkYigpl8AMNUvwDz1YsxZhxOQXEYztANS2w49AqV0FjvpG1RRJWRdcVavN73ODttI6tn4qTVLQbF@vger.kernel.org
X-Gm-Message-State: AB4q+uEC1trCfY/PkTG84rVlA48Hk/BdmzECXp2hwYzEyJCFE1/l5JSL
	YagBvWpkzSlT5kqc4YppgJVNgaoMte39Y9FpxP44OIECqSmcPr0gwRSHoEBrZ1lz
X-Gm-Gg: AZFdTZfC0enVLgCa8KoQBPAJ6KpNk37Ht02hItn+crhCEi5FH+IppPMjuhI5sjC5Kih
	LoQF+B5HiWXTWmowi4cHnKqlt/OuplnVRypB7zu+hJHug6SBJQ90g4gfu07w0p2VueEgyRzP2od
	iIHdoDHH+dJEg/Jir8//4GVFtb4c8YPlh4yndfs6bmnmwLAxi0/dWYXZwKcagUiUpDoG229fSmc
	nVph/665WII7FEfQVv2zjQLOIx2inh/fuO4praQNPNmFj7ELSSAYd7+VoVXbTCBtQ1CgOevA6t5
	Bjvu8us9NcAUCMiT5bTU7jGdAwbKD93d15KeCXi0b9+kSloc6qTp6u4O5a2VczJWZn+rtDDdFw8
	dNLcTnaQN2YMBGVX76mjDDJMiVTSo8hCEjEPEEhYwbqGC2Tj+Yvke/Elc866nSW1HhQrZixxCUR
	d+ugI28KLTg14Wy9y2uXB3c3Qsi3EuRyUwyOSkHki3WB3vzSiW496ZxbGwKIKna/9O7oFIKOikG
	O7fVNp6+AotLWc9sESVYvDbQlm0Ek1r7IHQ+6pAPXDHOPBVEEO5usfaEW717yL1e4uOCD0aVLIV
	2qFGowpp7pTPDZt+OdbfTMIHFdVMGuBdud2utwV58sb2RPND+whmEyHBupTsesTvY94rxmwpAm2
	D4xuAbnGtHDVBh+AVoxql6BfWjRsplVjbvOLPBt4b
X-Received: by 2002:a17:902:c952:b0:2f7:41d6:23ae with SMTP id d9443c01a7336-2f7722cbc25mr88630635ad.29.1798144312006;
        Thu, 24 Dec 2026 12:31:52 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm119788605ad.30.2026.12.24.12.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:51 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH 0/3] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Thu, 24 Dec 2026 12:31:40 -0800
Message-Id: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACyBLWsC/yXM3wpAMBSA8VfRubaaWbO8ilzMHBzlTztIybsbL
 n/19V3AGAgZyuSCgAcxLXNElibgBzf3KKiNBiWVyZTUYiLvhGt5FbnVVhurTJFLiP0asKPze1X
 1b96bEf32DuC+H5X30MNtAAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1094; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=XuytmCntHX5Za/ciQuhREz2/MiQWMM3KG8ygZRq5Yic=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jSbX/le1KVrtu76JS/zQBJOZIftOlbJNnSfS75B01
 eWb24GsjlIWBjEuBlkxRZadSp+/BmYUXr4j3LgOZg4rE8gQBi5OAZiI93qGv+KNd196pVtWH9wx
 /XbTmlemG22yk8W/nDi1Kd1s1XLzmA6G/96zf209IdJ6arFof84RqWBR+WfcjBG970862/qeCO7
 xYAYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
Chia-I Wu (3):
      firmware: qcom: scm: add qcom_scm_is_pas_get_rsc_table_available
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      remoteproc: qcom_q6v5_pas: decouple has_iommu and use_tzmem

 drivers/firmware/qcom/qcom_scm.c           | 13 +++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/remoteproc/qcom_q6v5_pas.c         | 17 +++++++++++++++--
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 4 files changed, 42 insertions(+), 5 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

