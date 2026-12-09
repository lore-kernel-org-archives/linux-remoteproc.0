Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844351;
	b=TnCj08/j17VYrxUp7x4XJWOmqs2CKvpnh+d6oj9mibg5UtmhyMcTSv4kaBIvpsPQv3ZW
	 r3hkhAtdXyWHU08hlpG3uKjY6HvjQJI5CVLoP+2yq9tVX2fNMolBCAGEH4GVVqggjDCaK
	 Oyq+S1v768Hl6i19MSxXhJ9rq/aGahuedGbtcDVRbV0XUWNLcw823OFPemeXtNtF1NXjC
	 4e+ngJSSTpZ2I8UVGDwsMHOnSjOi5N7ZACQF4/FH12rOcFZ3KEZNz3RmdWUR8Ou+UODy0
	 ns5i4Gr27nUDpktG29KnNbw4u8zwmQiEosKqF4JovyqWDxROCfKsQDeHJ/stcvLIBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
	b=CEecTNwzccQpOIx84PZHs7zEJ+nKFyypakMKYTT2ri8Rvf/fZuiUwXoc0bX4KDTUqbrE
	 kxenQLS0iPrr7w9lJ/M5aCgASj8ulWXfvK38yr2e+uLCYv7EF4TcN7RPuss+FoLRr/UfC
	 aWLqS455WfUnzPdZMdxFHBVmKn9dEMfIsNi0haYPbDcP2LwLnuXxxVrQEe6wWyutqg2SW
	 17+ZTneVY9ytRGJTVwFfFcwZuXqozLoZUZJicj6ycNQ/Eu39mJSkiouvVFC2b0O4pYPss
	 DxPnQgIBNb7gfI6kZCmpuxDaIFky6wdL17tGNsKEdgzhm2HvS98+5a8R61KJK6iQU5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p49g7ZSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iug8fGe+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD897606A327
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 19:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD897606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p49g7ZSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iug8fGe+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GqYM51062959
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 19:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qC2Ve+aFDHr
	CUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=; b=p49g7ZSbIju1rW6Nk4BU33zIoOB
	ovlzXgEi5b5zrkU9/eyar3fFKhw5b61awP7evkRlw7C/S5/8y4FLhJrHZPEjTkYY
	iU5o8LlvFzDwHeWlBFaEk1STgAdZUKQZCh8OzB1Yy8q6b8NR5Y4SKM+E89i6cWrY
	OB/zdx15wQf9A/fkBEr2aJdw8nQpclit4637TzFSrbeERHSoFuSThZfzQOBTZPP7
	FM9l7rKUAee/v1cjduu4ITkN9kXL58U0MKjJV4B10KqPzJnkNEpAu8mnEgCZbTLl
	gABgdQnbrNU/EwBowGoRlf1Y3hMdUiXS7CEMUMMK+8KUFS85Yo4NZaxKDMg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtd7m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 19:25:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so1010107b3a.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844348; x=1797449148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
        b=Iug8fGe+wjC0T3A8j+nyt3p6EqFu4EJtsDB7f5xU4+viSboVlp08StAIWsxkFAfxFY
         1VJ8wFEZYvMIq5ERC4szeUDWohHlWyzHDcoLrvVIRBpEji8Yds0eTNHWVXbe7ihL9Ftr
         z7mDP8agjtQ9a6KAWPJ9a/yHM4Ix0DJiFsC5W5SEcQFUkw69VqniUMZ30OduixJY+7ip
         OM1sS09xJqpQ/3tTNn+jXCJvOzCJwaVGKP1j8mYlDlhUVOCnwM/vRggDg8UHWdvDYYay
         XCtTpFf23PgtM4EwwOScdLDMIMBNUuSRV2BScIHb7lFef8TFMXt4t7vql2IWJ3WWcQr5
         CC7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844348; x=1797449148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
        b=Z5LXUj3+EC+/abn5IcCD6SRFzNAORjLujIFICW2LCOm6Fkmr6P7yLuEItLPpTCSNtU
         MTKFj8WVRyUIOf+MiUGOH6lgIH5rZj0iaRWBQNChwchiWf6p79UjH3xOJ8lvpG1MbRbJ
         yBL0j6anNc80bM/GXhujq05owroniC9RwgGQKQmZYfzeixuFMc4eywJ8oTicVuUgxi7G
         TSpVq97Uh4o7s4CIK/2DoKiVDnZfDwpa02Mpakpyis9Wuc7VaHayNgxRKmUL8M+9uoLW
         /eOWXFSTk/euPCWbuJ05F9115EsKhnBlfKC0WHi6tbMW9gP4SKVvhu7qTYu0JMgd+L/a
         TApg==
X-Forwarded-Encrypted: i=1; AL+hErFMDdqHkMiyIohdSsz6iB0AgtJ9vQ7ocYHJEjag40gkEbzZfY0HjXkga4FZ51Y7TOIAajQwZ91L0kYyFaKP9W3R@vger.kernel.org
X-Gm-Message-State: AB4q+uFcozPrdSgx1BUa80fHffDE1zTgWW8pvszCRqjXkgFu3Cg5Z/zN
	yVp4fdKRP85cPosm6jbAlVbPcDnG6bgvakUyBtJRP877sBwsRxiDoxclMONKEBSbOK3Wgo4aibs
	klK/+FXdgfTP6cBoJQbD4hUv2GDIuvwlmndmaU1oyPmmDEpBbSBBeP16IxY1/89EFpkjFpuAt
X-Gm-Gg: AZFdTZc2s9JOn0ZLI8nLeEzzNI4Tz71rt9sGAULAUpmrjIp0BGOTfWDx6b1GZr3lnVK
	uxIR8w2XLwo9NdLYENHkOex3uYoZim0YP5HsuzP6QMO7CkkHxdojd1QJUMGuQ61IqWgAg7QG6Df
	91SEhcdH5VA7iBkTYO9TlXqJe4vdc/80+8N9EFtn9aSijvSJOMwvmIxTCWNNS3uxPGfnDytPur8
	VCcXmGqneu9ZjWDZNh0SE9hYOr6QMfdOhkfvDVnPJKu1qY4snpAUdu28JON52GAAJwkSJI8+95c
	EL6JfheZjDW7vij6/bmUFiZ4a9j1RN26vyrLkeo7vOX+VVue5yRhANVMKliHB9kF/cwK5fq2LCe
	hVwmx86d3TPXcIwPZqCxDQQPa2ZNzuBp5ISAXzIyhoD2kESU4hN6f3Pz8GBRrCqXkL8qEZf0+iO
	01
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b86f35ed02mr3924145a91.48.1796844347730;
        Wed, 09 Dec 2026 11:25:47 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b86f35ed02mr3924096a91.48.1796844347156;
        Wed, 09 Dec 2026 11:25:47 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:46 -0800 (PST)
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
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 4/9] media: iris: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:46 +0530
Message-ID: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab3c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=0taKFLn-hLWpjNWZEgwA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+F7Kb6zyGyXU
 rkU444LdKLcjTFxaOjpBg8JooqadiQcWFdNOwOyUL4BdblZyWWy7xzTkZ1rWB1cjQ+Da+6ibKK2
 WoigaA4h71O9HcYiGhPsrMbAHRZ0oQs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX9JafChyKh96X
 hoWPYRDQQzP2pXPgAHmrjFm1xzgVEKZo7SA1fy38uOYyPQBPB4XRk9f/tF0FJv4ckazeqaT3vcc
 S4T1TWQ6+w4jp4yJVPfatGhw8sHGUUox2bylqyfru4jcPO3HJaeIHHArPgwf4G82oppZcCJFxgV
 jsHx69JOXeu561c1T8SdxacvIwL9Dw54jznkc69MsHkhZaUsHLrtkZguV4uyHOcvVWropgdDUv3
 gyVC/AlGFkvj6SbmGGieCMCHqnpBcIONNNvUIwVHShlxtfXBH1sD1dkqS212vsg1W89aNc+cdv3
 rJFF70GZNhOCpS6oEOlfevd2Ni/1xWcmt1uoug70rRYjT8mM39bbQXxqARhKou4jp1OVUpDCDik
 JrnqOS4osaleEXszOGxT3zaiDHzimDkYklr24YNQtnwsSRjIxeES4/R5De4MyKhWBhX4CuF1UhN
 yw+U/9GlyCsKcvFyBnQ==
X-Proofpoint-ORIG-GUID: aSMx1KMVWl4Sm94wf3JHGwp7I5j9p2lY
X-Proofpoint-GUID: aSMx1KMVWl4Sm94wf3JHGwp7I5j9p2lY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
metadata initialization, memory setup, and segment loading into a
single API that does not expose a PAS context.  iris_fw_load()
calls qcom_pas_auth_and_reset() for TrustZone authentication,
which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with
a PAS context and can handle everything qcom_mdt_load() provides,
along with additional functionality such as shmbridge creation
and retrieving memory from the shmbridge buffer when the same
remote processor needs to run while Linux runs at EL2.

Embed a struct qcom_pas_context directly in struct iris_core and
initialize it with qcom_pas_context_init() inside
iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
with qcom_pas_prepare_and_auth_reset().  The
iris_detect_firmware() scan retains a separate memremap window
after qcom_mdt_pas_load() completes, since it needs to read back
the loaded image data.

Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
 drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..01d1e4377812 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 #include <linux/dma-mapping.h>
 #include <linux/pm_domain.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/v4l2-device.h>
 
 #include "iris_hfi_common.h"
@@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @pas_ctx: PAS context for firmware authentication
  */
 
 struct iris_core {
@@ -129,6 +131,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	struct qcom_pas_context			pas_ctx;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
index 16e19c65c7ba..b0f07a9e5a05 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.c
+++ b/drivers/media/platform/qcom/iris/iris_firmware.c
@@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 		goto err_release_fw;
 	}
 
+	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
+			      res_size);
+
 	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
 	if (!mem_virt) {
 		ret = -ENOMEM;
@@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 
 	memset(mem_virt, 0, res_size);
 
-	ret = qcom_mdt_load(dev, firmware, fw_name,
-			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
-
+	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
 	if (!ret)
 		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
 
@@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
 	if (ret)  {
 		dev_err(core->dev, "auth and reset failed: %d\n", ret);
 		return ret;
-- 
2.56.1

