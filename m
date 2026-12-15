Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350409;
	b=x9LdLb8rge++DBDGoT3fto/US0sB6tHBp/Smr/yIqEA4uS+Orz3eoi1PyBDueBhW5lvF
	 hAS73Qcb8phTfid7XMNR11SjM9mKQGLuwDEmV/klZtWKncclFoyIzBj1Yyt5FChySsccD
	 A7kSJEyipzMP8aQuFNgAQPO18zY2ZSsDe0dxtdeV5ZUfSZRv0XiqFMInibsW1ZSgmVQ2b
	 GbM7heWiTNzQFi1RnvTlMhJ/QUsgLa114wbaGwXTfurpQTi30zhRKAgoRbMAFuqwjLqXj
	 SoBuvaaAwZWY1yynDMpfEtANID1Gf9lWQZz3z4DYLIhR7A9xQanHxcKUJsmIjxU4Wmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350409;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=IckSDTcZ7t9eEEEzXTcsFbM8rIrEzN6OQMmCqHvKDl4=;
	b=3uyxsjPBtdXYX0MKa6kw9PmYe10v3N5HfKgbZfcs0N4YPhAcU6K/0KGHWAoOMUt4aqBN
	 G2nU+Gnj9CLU78h6D9S9Jz9w+pq8edNG5xd0ot8UyB2mUD1HoAwGr7Hj+6DxiaE5itWgE
	 xkTUh+p12/SzVNdjF/U1CYRDJMYbr1F/ekjE+y+Ke2s5Xge8j/GT4EhvjSQ8bygbKijLh
	 r/66O8m8Xn+TPI9VCLwuse9AOQGS2knAaZYwojyOlARN7ipBteC6/HxY/rMdCqUSH0NBF
	 +R1T4tQEr2biazftRggRRtAWmDK0tr/O3LoSlAVK7KY3nh0zsK2PQR8RU8AVjGutezw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2tBtiA0G;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16E9606A693;
	Tue, 15 Dec 2026 16:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16E9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=2tBtiA0G
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076efa9;
	Tue, 15 Dec 2026 23:59:59 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] remoteproc: qcom: guard against toc_size underflow in qcom_minidump()
Date: Tue, 15 Dec 2026 23:59:59 +0800
Message-ID: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e9dca03a1kunm9ef2e4891f28fe
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTBpNVkMdTk9KSx5IH0NPSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=2tBtiA0GFksBVvyLq9tlo51tX0pn43EbGPAPMIKqtMzR9S3YxeER401zJ/uOw44Gpdw/3NK+ZIx/aK131mbFeM6pJvQ4+p8kgYXZIlSe3ElA+pmRS/O5Ivhktqdry4iEygK/JlUEEEiwOLVBfn3UB+QzOR7qVawdcq8ZdhTi1sg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=IckSDTcZ7t9eEEEzXTcsFbM8rIrEzN6OQMmCqHvKDl4=;
	h=date:mime-version:subject:message-id:from;

In qcom_minidump(), toc->status is read and num_ss is computed from
(toc_size - offsetof(struct minidump_global_toc, subsystems)) without
verifying that toc_size is at least
offsetof(struct minidump_global_toc, subsystems).

If the SMEM item returned by qcom_smem_get() is smaller than the TOC
header, the unsigned size_t subtraction underflows to a huge value,
bypassing the subsequent minidump_id >= num_ss check and causing an
out-of-bounds read on toc->subsystems[minidump_id].

Reject SMEM items smaller than offsetof(struct minidump_global_toc,
subsystems) before accessing toc->status or computing num_ss.

Fixes: 743cfae79d24 ("remoteproc: qcom: Fix minidump out-of-bounds access on subsystems array")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/remoteproc/qcom_common.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f..c7c81f5ae 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -163,7 +163,9 @@ void qcom_minidump(struct rproc *rproc, unsigned int minidump_id,
 	toc = qcom_smem_get(QCOM_SMEM_HOST_ANY, SBL_MINIDUMP_SMEM_ID, &toc_size);
 
 	/* check if global table pointer exists and init is set */
-	if (IS_ERR(toc) || !toc->status) {
+	if (IS_ERR(toc) ||
+	    toc_size < offsetof(struct minidump_global_toc, subsystems) ||
+	    !toc->status) {
 		dev_err(&rproc->dev, "Minidump TOC not found in SMEM\n");
 		return;
 	}
-- 
2.34.1

