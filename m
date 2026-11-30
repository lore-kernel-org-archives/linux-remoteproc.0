Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041087;
	b=vE35YX6dhZeuUHD0gDlHY5gjh/ynEKI8EM8IQypsbRRGdjuNuu5yb0PjKE9aBQa7ribE
	 dcM9Mu4aiGVDBjvldHc/0iqKizff4n80nJ0oP82IS/ovA10z1xJkjcJc5xBMu75B7t27S
	 jQonfa6vz0rtZRTHqW1/1F0YkYZQ76I5m4o40AWfeCyoLPuaJ52rWf5ejAUxV6L4oUt3j
	 /O3wLwZJ9gRecGZUuMumk03eQK+K/1udDsxEMUALg+NS2/gF7DjamqV6kIXzmo5aVbpfQ
	 LR2Tfrc6d956u61ZcIPG4TsQ92s+G8HywwiafFk+xWkXgsLhHvvOt1R0rH9MIjhEYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtOqVy5a4Tk=;
	b=OUgo56LAVuKrVWfSUunetG2OvJuEu6r47eA1NdPznkKDyqnDgWc0y4eMfzQ83ZZTLkJI
	 DnwEvimUKMu6pCUL7AHJng9D0/iF13xP1LiFkuAyJAwOKFZTh2cQiN1OB1z+w1dA1fU8J
	 eXjTj/RoxwqFr7dPTpHVERRcLTTeFLDftvR1hznqFV99JxFFk3lt9ugFN+K6TVWc0rox3
	 PIPV0NokXkbnl38+t2eHu5ngziQVeYfSuwVUxsyYa5FhKn4RCR6vtkt0MaEB7ryYQwcv0
	 onlmCYtJ0q2pFu/HYD8WSziDOolGHULGBdOcJ3YjvfGZvEKEWEqmiQLkaXpuFl3wBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V9TCK8D+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A57sRjtI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F72B606A320
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F72B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V9TCK8D+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A57sRjtI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfAh3935113
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtO
	qVy5a4Tk=; b=V9TCK8D+TWVNIgW1bBMJRVLD/mT1euLPCEX+boeTnGFyj5RI2s7
	bPlmfIldTACgYbjoQVWsT6o9k+eMOeTA6juPrvJjDiQtH2r0uav5Bw0AyPrJ+oNG
	mateWXyykckOmShMlYEizr6I1ze2mrBCnzwX2cMKei4mj+tO+1ov1zC9rj6xJq74
	aG63K1P+b0rGymemFr7ANP1liHuzvSyme7aZ+MCxl63Ra+kPoCTrBjInAJliHGxZ
	Wha+1HKcJGPvO1qbcAMWwyeFDLdxXxD2DJQRk9cuE0BrPoJAbOfUdbNZI5qYpV05
	a5uqGqWAq32EJbUY+EWoPUyMVbqOmakxLow==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjr7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:18:06 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702a3e438dbso8179782eaf.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 04:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041085; x=1796645885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtOqVy5a4Tk=;
        b=A57sRjtI70WsFtRg5whMemKqzMQIG7If+AeNtt4DAHpuUjdLkF3tvV5ADj/6SJAhFL
         0MmXb0PlqHk94Ky2jTwTqrV0aRiJvJsEh2eeximtTKGWdO1omEizXP+XyeHtw2cfnVrb
         T4DK6F/BXEmulYMMCNATUhw5+8Brb1fMtSrNS36tC+FeHV1pK2hLpNHgB/AZ+71yECYM
         zsuvZJTmuWl9f3IjMx9dYFN+Lpvn/yTbmLmndoW2yJUreQzp1i+wIZVtYqZAauzXTyF3
         3f+v8cZI/oPGIruvXTAFfknf04EuuGNqr9BprMXkgIgmDbcpPT5lUmRiV1DrgxsMdbZJ
         bQBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041085; x=1796645885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ne5nCcOt+fN61AD9NZqwzD3X3G+P9yXBPtOqVy5a4Tk=;
        b=h0geAv8ux8WxVD3ZJQLsvC80ZAwqJx0Xip6EeA5MoJT/ToHNQqmA5lvnAe5yFeLJbr
         M6e7EyM4iRT3frLq5+Jrm1WLBOf8sBO2IplPPqp9h01Z1MVuyStks0vM0gW/Qi5lefQF
         P45NL0B7VGznlVGBkcyKwE6tJqjpKWSrtVoPJ2SO57OElrBbb40MxHvpBvrlfDB8rJiJ
         ku/QqvwcwSVJUIXVfOqwd1VS9tRrUW3IICAOfVKNuFCLMRdFU9KFx/vpQ0XtxZwVEKIS
         EVB8eYRjJ2v7a2xGJ3T9JBCjL7dbdvWpssPhAbyXNQ5LtnjJtFbBZRgb9LeN1T20Hvr/
         McAw==
X-Forwarded-Encrypted: i=1; AL+hErEwzdt7k9evIDIxveiA7jj10zwxRtcNSUw/Jw2siUMU2FB9y19SyRMHzuMjsYMIZkP+cSC3kk84UXJKhKIn0BqD@vger.kernel.org
X-Gm-Message-State: APuU4Z+RD69NO5WpFxVMkcgpKK+pO6jSwM0izHbwqKdLTtnu1+q6oxYy
	/+5aLY13XCA5Wqie5wIcjLtLEVLOBQG5Nv565TvBmYdBiuFy/LurUAdj448zjk30y907vgieklt
	ewiIBOrleTmO3RF3s5fTnDhcB7ED5YTGQgBljCJ8yFVHDOzSoFPbBEQwFO7by2Kvhk1+Fedm3
X-Gm-Gg: AZFdTZc2crTLGQ3YiosicJ0yN2oQ4dTbgzTulmPjq4BFjJrSbxnwJo3Dcd1JzOlYYn7
	KzBkRfDDWvlolN2KiPCtfBN9eF04p/rGGoI5jB8dqWBHZ9sMt46im3g26dVbejQPWMnQm6GyLrv
	uvXL/Oc7bG5+Eb54YgI6/UHzzX6f1QWAac9y3rf5X98BbuHDBYWMNITaPYLeCN+f596k2bKsS7i
	YsQ4R8V/ifMg74f5N7+7lFMDEWu6cHB9VT/rHiIefxquq9Fthiw5pZHqfVBS6AV2jnb5nKT8GdL
	6232DrQ4Uz2RnX4qEkEQJTbTQ6kXD/a1K+vHAhUXrAQ0BXvSuK9x1e3q6mJRcBTDh/0oUfmYM8z
	6QGOv12Ss02qshic5eZEVW80yJD19DuO9OyXAyv5Loq1GD5XViE1K/1+6IxqnW6UNxn23V3GVJb
	yXMcgjBGxRbCVn1Wir5u6tT6oWgsGqVkuAS5Z1HQ==
X-Received: by 2002:a05:6820:a10e:b0:6e1:d890:3825 with SMTP id 006d021491bc7-71b39402c96mr21169304eaf.18.1796041085475;
        Mon, 30 Nov 2026 04:18:05 -0800 (PST)
X-Received: by 2002:a05:6820:a10e:b0:6e1:d890:3825 with SMTP id 006d021491bc7-71b39402c96mr21169286eaf.18.1796041085020;
        Mon, 30 Nov 2026 04:18:05 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm27472290fac.8.2026.11.30.04.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:18:04 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: neil.armstrong@linaro.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_pas: Shut down the DTB PAS context on start failure
Date: Mon, 30 Nov 2026 04:18:01 -0800
Message-Id: <20261130121801.802305-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX5GqhzoojNdxa
 +S+enobcEnqho6LAZo1dV9EHTg/C5+867duvZ3dUCmfvbF1I6X7TwUoq24o2L06GR1HZE6fkfLo
 Fgr+LGaumZ1+eQCj1DiLQfpuSI5Aph/Jxwf27iDQGJvT25wDhBC9lC2CU+v4ejb8dpnFVCFMXLZ
 yc2FK7TQYsNmdzxwMu7aeAHNnSSIttKfJgcbB9xCUAliDZOMi6yA7S/Hd3NX3jGQkRc5BOXgQyt
 Xd6I7Ef6t7Io6P+KYW/ZFAnKDPzDY1epWdlD5nrY2hzYWx8SlgCn6wSUeQz1NvgfJZbgowv52Zj
 i2pjtRQgyLhyiKk2p6l4T9ed2+W/fxQ8s+Z6QSy0TtwT8nloWYxsJbtvfte/BDdaeJJFiFequUO
 vF/eK/jYO0O5ynTARJ69P+At9adADi+w14GosbFcdaZvTZMXzWuZZ6roYQZ2q/FBsEM2PYFKDLt
 6hVCFtqDlnTQgdktk6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX5lqhUiodL7fY
 84/mZmCuznJQBIAF5ZAHeksRgtIuUoUAy0evsSQN80SaL+wJLaTGxKK5xBkJakhGfB/P+cvobjV
 4k2tO/El+uZYB3lIO6QDSNuOvnA1X00=
X-Proofpoint-ORIG-GUID: VygB_RKKubMv7NUUefn3Qu8DvuSeTSlg
X-Proofpoint-GUID: VygB_RKKubMv7NUUefn3Qu8DvuSeTSlg
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d697e cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=L_RstkPmjwe6B1_13QUA:9 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

qcom_pas_start() authenticates the DTB image and releases its reset
before loading the main firmware. If anything after that fails (loading
the main image, mapping the carveout or authenticating it), the error
path releases the metadata and unmaps the carveouts, but never shuts the
DTB PAS context down again. Only the start timeout path shuts down the
main pas_id, and qcom_pas_stop() is not called for a rproc that failed
to start.

The DTB context then stays authenticated with its memory locked, and a
retry of the start may fail.

Shut the DTB context down on the error path once it has been
authenticated, as qcom_pas_stop() does.

Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 80740c1bdb1e..3a6384f1cc84 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -389,8 +389,10 @@ static int qcom_pas_start(struct rproc *rproc)
 	qcom_pas_unmap_carveout(rproc, pas->mem_phys, pas->mem_size);
 release_pas_metadata:
 	qcom_pas_metadata_release(pas->pas_ctx);
-	if (pas->dtb_pas_id)
+	if (pas->dtb_pas_id) {
 		qcom_pas_metadata_release(pas->dtb_pas_ctx);
+		qcom_pas_shutdown(pas->dtb_pas_id);
+	}
 
 unmap_dtb_carveout:
 	if (pas->dtb_pas_id)
-- 
2.34.1

