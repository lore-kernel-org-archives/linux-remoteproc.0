Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844369;
	b=09WWo0Ls8ycloWAuLWZVhKl04GxLtweYir5y+KBbIMZtJYZfvPy5ySLq5XpKhoU9FFfd
	 p6Wf8rk4PmfuVoiZUvjcE0UXJd96cwmLDI3GqyO9NtJPbivE9GJxaf9iUskiNBeXp4dTU
	 U7b7AQojtHS/Ju4Jk9TT1Dk4u9eZHJStbJKoTwM4RJ6uK0AmPymdMw9ZNDipwxCbCHlFL
	 VLprj0McsP1X0UblKw6LhynD3wNRldV/dY3SCecLq4ynlc1bhA7ODph+11/OGeTol5Xl7
	 CfkTZFBDk4zU+cZYYP2hJVpDnmr7K0KgnqrniFD/48ZJAGsZ2KThS6pVIqJei46Ze0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
	b=sJCF9PLwzTy8E7FQr8PpDoFaIyJVD8hOSgjaWZ/F1TgizDzxQdicDjwnb5/aNZjo1bu9
	 94M2qYeexPTzSnoEutWdgZ82egnub9XbQWjKSIYKiMRnYWfhJDG+1xKLeHaVHr66AR9WN
	 tgXJOuedSBZPLYmNiuaB9hUDaaof9whXkR6/Ocp6GR68hVA6ctsPLxxBPYOK48t9WmNAd
	 JPjqumrKv3Z8Qv0hOAJbBhClfuKlhpyg05pdt8UMAo7lw7yuhtmhjVTpVDGHLsHoxgq+Q
	 vaPt8V+5+r9XXF0ktnfKWICmFJzF3NntQn/4pCGT56DDiLYeWvkVz4e9FW9bWDh62pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbNXNDP6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMc0YmdS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AB1606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67AB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbNXNDP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMc0YmdS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GcUeN1062884
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JurktW9Q5Pa
	3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=; b=jbNXNDP6cRsbi/EFq/QzjdJX6qE
	0kZmQ4xzigM51BMVJwM9Dmv737ag8Psb89riNWyTmXUXY7b/gDil0L5BEMXQUxnM
	fuE/kzTCAiZIjwqIeKLr34qULKF9iGKkYDzSfV9oBtPmW9dOAuLmRWmuIvRsMwFV
	3eFRhBh6dAEQp2P/DZpO3N0zpGu9y6crJxhduYn2QAupS9lM089zXsRn4/bk9gUN
	yrW8BOABGuQzSWLOJvK0Zh6zD5ngdWW1ATpl4kVd8vnqBpnBfsymTZlYzeaTKAx/
	VZRvODetj1OR+pHpWomQ8idzSUzP+ZBQUi3CCwbRF6rlbx1uCecL26vCiaw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtda0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:26:08 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so1108569a91.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844367; x=1797449167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
        b=eMc0YmdSAHliMFBJvLEbQLuDhn6zdRenxRH4D8sut8iNGJIrRFiOZ970alyDy2RmAM
         yXaK4V55vaEgm3serOIf4bXjGNb9TcLmYoe1goiI6wJbyswk6tJ0U+OJ3ZqNkDa1GHuW
         U8dFA3N8HlkLgE76ELUV0HpwKeweODe2Ya+jUO1PoVbdJ6ktlH1jGiYntTkzY37hoqaW
         Ci+Y+mGGBd85qwMZAr1zZFotU2Z3Vky5Ihjod1NDers1don6Tk785YHWNIdfOTx/KkIJ
         P6cIo8A2j1fziT3MeYAN9H54qc4XaSxw8FPgpiqYxwtNdFuW2+okzoMSVP+2NpdNRh6L
         BpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844367; x=1797449167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
        b=OSlUzrAdMxsLGY3LoZTv5h6CYxVswesPA2PX/UGJTN5xV8PhPNbJ2OigwNl7xjuiYW
         VZWZfaUxj3xaFSlGaicYjGnvzfj8EJRcNjdFMwLeHFBKawIaKR1l0hRSQQxP7r2p3uQl
         ++EchcBPLITro8CLX7/SYLZ2eF0+xqSG8NPNiPkt1BkVKNlOatnzXbNY8BKsJBrrZU73
         1p1uRVcqEhdI5LyEp+prKPjCEQFzLOycG7qW1cAvQnQsjsQuMM6FGZKqDFU2I2ZfQuip
         8aC+z06ZVfoFl1VbCfFScdDCVN93p0FC3AeutNAtniCEH7MIV+Gemq06zRE0r7PgXkEq
         ZsFg==
X-Forwarded-Encrypted: i=1; AL+hErHP92qGR6cQb6dbVRE6unLgkY5k+UN9KLKRjLJ3KU9RhHpaRV5LSeusrkUIxLGmEGVgw36eOaZxqjayIeaCNoup@vger.kernel.org
X-Gm-Message-State: AB4q+uFbrx5byw2Kt8lOswl9zFZdjPM12jHjIKPDwoH9U/Ji59zXBv9A
	QFeN+z3e0OuSp2EGUESGHK+eaEJNvg6W01VfyCf+IDVOVQDuA2Wla6Busk2HGoameH41iLatdJs
	Y+lmuXgwD6i8KnIqc0WJGICz4L9nqEPcoBgeAtuNxrMh35EZmIbjFoxVSMMLcozWofXk4Y/Rd
X-Gm-Gg: AZFdTZf2UCxTZ9DQJtDBpcqMuUQ65hjdfE4r7vgV0sLXzSvOhgpSVl5lMVXHxwXCB+S
	FKXxgZibKGvxobrDZWDOxi92Qggbl0nW+QzI1E8zekrghQiaHJrcZTjArcxkwRMNR7XI4kTHZ1m
	5i9jc7b4nxcahTa1RuMEc4hFZT0ykWAVDgOiKeu+vtOd6TL1c9vBgguJBzaRcV5Owuw9I3KJJvz
	2vTurxIErcJbubjiBodIGRYD/paXzkCDle4q47NhayC8k2zhwJvFWvbR/Tuvkg3mINWFqv6TPp/
	PAfU9ICFFF00OzSjaRPn5ClCtHk4Y52L5BKFTxFxfk39Q87jMKP2+Hah0/V4Rn7OMmALFyvLCxD
	aTvtjFwyHnt/3EGCFbz+fr4mMwAUdLtT9wFr2lvShdhCqVPL63roZzg8PzSym5eacKgJzbuMsCv
	RJ
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr4316021a91.53.1796844367123;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr4315988a91.53.1796844366508;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 6/9] net: ipa: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:48 +0530
Message-ID: <20261209192451.2978605-7-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab50 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=P8P2WCEqvqb6tQ3B-mUA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXwwMt5JhVYdCP
 EEiVcijTQ/VwgJx9qnmUhaAeuoOsRmqn3FJTWiR7KDUJ8u7gOoIfCIuX7MbKKDXV6UMYHIZgbqU
 283YDMf1UD/f6W5lmQJJRLqEl+trbI0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+Wm+txUh5qlK
 glkm0cvVKYzRvNB7i6WJuOrSxgQ+LsgNH1kyJ5HLDZwYDLpzAdqpeNETXK5n/uZgwXOS2U8gl+a
 RCdaCm/e8HYPmWrn0/35Ctt3n9ue01uP+BNgn1ZWcbG5Q98Pml2kpFEMbvNTk8Kgshb6F3cCkXD
 Urm7T54WaVcnH+NT52pQA3QxqwSuih4BjO/+oChxB1jbkTt70J9VjMMHGe9Oop8OZqTGgpYoirj
 NvQHPiL11mNXbz/vgSDVf4Yk9Sql29ym6VGxWcUA32Xwb9Uj8fWifaZ+iMAg3CxHMZpFGYZqOKZ
 b/Hkogf0MziQ5pKCMftp/qRnrr+TK4k3xbOgcbcgYQMcdRhrkOYC62voQMAA3B1CZI+d67Umg7y
 M7TfUYh8+aaobMoKrPaztr7r24ONJZV0JgRRCJWaumSaXI7UHuvKP1SxvAg2Pe+Uskx3eougybL
 W9C14JzbrgJpfOOVtdg==
X-Proofpoint-ORIG-GUID: PTehMo2b_NIJa3MwZjlmS6Ap2Kg4A_5u
X-Proofpoint-GUID: PTehMo2b_NIJa3MwZjlmS6Ap2Kg4A_5u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

ipa_firmware_load() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace the open-coded memremap()/qcom_mdt_load()/memunmap() sequence with
qcom_pas_context_init() and qcom_mdt_pas_load() and
qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().

Acked-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/ipa/ipa_main.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index fa26f36f64e5..883bafbc67bd 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -585,12 +585,11 @@ static void ipa_deconfig(struct ipa *ipa)
 
 static int ipa_firmware_load(struct device *dev)
 {
+	struct qcom_pas_context ctx;
 	const struct firmware *fw;
 	struct resource res;
 	phys_addr_t phys;
 	const char *path;
-	ssize_t size;
-	void *virt;
 	int ret;
 
 	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
@@ -615,24 +614,18 @@ static int ipa_firmware_load(struct device *dev)
 	}
 
 	phys = res.start;
-	size = (size_t)resource_size(&res);
-	virt = memremap(phys, size, MEMREMAP_WC);
-	if (!virt) {
-		dev_err(dev, "unable to remap firmware memory\n");
-		ret = -ENOMEM;
-		goto out_release_firmware;
-	}
+	qcom_pas_context_init(&ctx, dev, IPA_PAS_ID, phys, resource_size(&res));
 
-	ret = qcom_mdt_load(dev, fw, path, IPA_PAS_ID, virt, phys, size, NULL);
+	ret = qcom_mdt_pas_load(&ctx, fw, path, NULL);
 	if (ret) {
 		dev_err(dev, "error %d loading \"%s\"\n", ret, path);
-	} else {
-		ret = qcom_pas_auth_and_reset(IPA_PAS_ID);
-		if (ret)
-			dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+		goto out_release_firmware;
 	}
 
-	memunmap(virt);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
+	if (ret)
+		dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+
 out_release_firmware:
 	release_firmware(fw);
 
-- 
2.56.1

