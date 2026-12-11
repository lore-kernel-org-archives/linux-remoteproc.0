Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970130;
	b=kSIoMpnpju0Uz6T63x1RY5PRC7lMklT0gfiflH5byrAa3qOxpTZqQJH2/7SzNF3CKo3c
	 5GXDfBg80dTiopAdBkgPsUmP91z2jwSZrbzNEHboTqrR2QEvD9umBWkiiCBDSFZH2cgy1
	 7E21qczFPLHRHcdtLEkHzrokc7aYiHDz8eT/4v/4YpH5iesKrEH+SQUodWn2kRZuma5dT
	 vZJmJEPQFJ21OvwTJYBAf5RazU/K9cF6uVnxI86TCLKco3iPNrcLy7iNhRuhfVxKg7GoO
	 cBtsJ+duv/xk2E4sqGYyumOMC/i0vuwMRG1YU18e4tGN4GDHtNAWZ3BkgyQE5cq/vOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970130;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hkActs7Pky+khxmP4X5D1SshGGLOuhIGpy9B/G7iwTA=;
	b=PPguICFZ6hvDUluIKwxbmIFO+eJIK3bd9rVINGBNPTYOpxC8pzGZzRmbHfWAmbnjABsz
	 ARlmf+8eYFlf/4gTjF2GBFWJq9DDqhXqNlsznwuJkDdZ9nTDBxu2Mf5CfHzYiEhu0l9jz
	 xqf6UwdnzZCRN3AKN/EEUEIxxIvBYOEIPGrTYktBUXFwmijAv3FG/5UfySC2HOR3jSIh2
	 Uhp4Jh4Z0ctoEGTxARbausKqC8rDQsiafRnQir+VFF0Xq3WNvYPn94ToGeS61d8r00wkY
	 muanDDSn8SGLEzV3tUwd2SdPBMrGT5ZiguhwSTKEPsHJCAlkt8WzOz13WjelpsZZRhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzJrYOH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B52606A685;
	Fri, 11 Dec 2026 06:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzJrYOH2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970130;
	b=jHi6nESWvEEVPHQSIW6ItgL73sdD5n8jZYgEBPhyBJ840ahGuNj3HAO/1MKWbEbZR5ZP
	 pFfNltBjv2e7z+X7vWeZP85Sbyfd29GcxTnZrJhndBaO+pT/F3GjpZEwI1kmZS8i/7LKY
	 Z524jYZ0hxIa543dbbGFhfLEAHUsaTilI4E7tgbIIRJPFxBLHEYRqiScobpTfLeTuu71n
	 tj9ck5U+sPX9DTdDVv1o5+SrMqtJktWj0AinKrsx6DILjtjyIy7fU7mwaX/1dK6YnILeb
	 5Jm3ha87Kbte0m5AdbOpW/dN1jacZSsRwF5LgA9QAwuKxzIFk8J2MP3ezO419bvpQyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970130;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hkActs7Pky+khxmP4X5D1SshGGLOuhIGpy9B/G7iwTA=;
	b=xRcLyxmbr8DT5EIXwLAQMELAky+q9MO7vPCBPCFMazzbI+5u0yj1DyJe4v2V3G5SZPfI
	 pxKKXimyk+VyvUwpffKzkANuCRyid2tJ5kzDSPk+tUkuMYbfSkZ6qMYbsVZdpNH7uRMhL
	 gj3KsVbq0ICE+gnq8wc7WDNTR1LdxGukwAKfdUeaXwxoPB65CcYK5xYUxPSQR+OiwyiHS
	 MN8Mfd2dlI726h9L14MkGHnIlPwScRzwkfYS5fpKXiP3mvVu8mkFEsh21mCnE4nRmoojy
	 yUmdT2PYTScnDP6L8jSUJYVlJbF9WxbBF2eYJ3Vz1kuVvzuN44lbEYQPxeMVaKAqT3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D20AD1F00A06;
	Fri, 11 Dec 2026 06:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970130;
	bh=hkActs7Pky+khxmP4X5D1SshGGLOuhIGpy9B/G7iwTA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XzJrYOH2YbXGISUAWMm/y476Gp3IwFjfnUbEG4sDtVPbJW73vKv5TH0QcqX9I+7N1
	 sOCCQ0PF79U8PANjdnw4AgFYNJgGsDzrF8JHOnL7RjfWTXPTc+4CpzfVMcpifnPHK+
	 pxWdwoe2No5RiPZSfGq3fSrnsfZAmmeNoYPsWq98rDQ9zCm/MbUKv0QUnrZNJ4Cgin
	 xDFBY6uuipiPfYWYM4fkb3ZOKDDIeU7GPEhrY+0PyLhhg4buKhX30ds+8KPxAQyZb+
	 ZMNqC9W74LM3kLn0ouRjZFFgZJn8Ax8QKrjTaKuYHkEeq5ed1OPkVaJVrEVAjODYsW
	 U5NXq3gnCcCFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DDD95256A;
	Fri, 11 Dec 2026 06:22:09 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 07:22:06 +0100
Subject: [PATCH 2/3] remoteproc: qcom_q6v5_pas: Add MSM8937 ADSP compatible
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
Message-Id: <20261211-msm8937-adsp-v1-2-769130a489df@proton.me>
References: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
In-Reply-To: <20261211-msm8937-adsp-v1-0-769130a489df@proton.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Abel Vesa <abelvesa@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970127; l=1200;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=IPZFgbHNiDT+RlIn8RycAtcT4eSGRy2LX4IxUvHzk0s=;
 b=9RS6a8J3Gjm3a2Nmashwa6+EkVTUUFmXUme/XO3xUT1TzGPJ7N2ul2Yrbzpv+IrVsL3zcyDRW
 pUSAdgk++uZBm/sdIZv2bbZi6KvXfPgB2FHbgwYUio0vV7ft7+hiQ0X
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

MSM8937 ADSP uses the same PAS ID, SMEM crash reason, CX proxy
power domain and firmware naming (adsp.mdt) as
msm8996_adsp_resource, shared with MSM8953/MSM8996. Add
qcom,msm8937-adsp-pil mapping to that resource data.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index e7dfad27e..afd8126f8 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2000,6 +2000,7 @@ static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,milos-mpss-pas", .data = &sm8450_mpss_resource },
 	{ .compatible = "qcom,milos-wpss-pas", .data = &sc7280_wpss_resource },
 	{ .compatible = "qcom,msm8226-adsp-pil", .data = &msm8996_adsp_resource },
+	{ .compatible = "qcom,msm8937-adsp-pil", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8953-adsp-pil", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8974-adsp-pil", .data = &msm8996_adsp_resource },
 	{ .compatible = "qcom,msm8996-adsp-pil", .data = &msm8996_adsp_resource },

-- 
2.56.1


