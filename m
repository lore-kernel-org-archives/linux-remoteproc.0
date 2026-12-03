Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=p5CMnZ+tUgZI9iG30/vUFOR55Iyt48J7VB9/O+RQ0G6Dnniywptw7ahyfZMGkZG8fKSd
	 TCg2jJH15nqN1cYZ90FjLH+bZNOIdOtgjXfcRUC298TMwW42Jz5NkuYnXolXfnZkeq7nO
	 25FO6o2bPD8rtYgi5NuF62diT05YdWSgGRyZ26a501Uueho84YJCxEAQPn8uxaDhODHXO
	 Dp/jysC1E4oqwDSYVvWB82Bh1YIcfYO25mTuy4QSkf432qEZ7M+OXttCZpnssQom0vLQ1
	 UXu576KSfdBNqg3zfNBWK8SZ18+VnCudAZYeuoniVlJ1NZkR6C0bB6i0PKgTsq6+d2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=e2qcQXmMVELXLdvxIy86KXt6uzdWjd86sGmFGB/00YPG27TW1ytTCp+Bbp0FpQNZ7awS
	 7zDo6teC4HHHxtWX8QY2g8JqP0oi3BsfiItW37yEzyCDhnDJpRrITsb7AnQNjaOYCh4AQ
	 +fdC5N13YG6td9yoU+azsGNFGuWQtgWEGOspFhUle4/ypjrtsCb7M1FLvApbHQzIYjEvO
	 KcITAFsRvHEGR2vU1pPqYItJPS8ydpFfu5itbxeEjAwPx8jfHI3L+VFJTIyjdYbgxJq9r
	 mS7pauW08qZw7X2F1C8e8waATMe5AFKpAZX7iu0TZvYQlET5911SAkKi6GHeL4UIDBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD15F606A335
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD15F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B354Vo82611445
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78cvr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67dcb5f084cso26275308d50.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=kCr7lbv7uTZqN44WT64I6e9NRKE8mF5PDtuKPM36HV0SRT7i0U3ZSW6I56rcxGJLQC
         ejAFAA7kK8Ftt3DjlMkSzgz6HMg9mLNz5N+GoKkPDjaQR0pbsGRWJqQtNj9ypjkpMlSL
         T8nBxjzFZQZaTwKjaybBmoL1gbaC0Sz/8xun6tAKX0+U/YDgWQdPBYaIg+2EOD5c+dmH
         d4pXGKol/T/yEfkuWThhruTa3CGLJwwTPg8ng8W7j/fKT5HiwwcmJfpoexSJZHmbxHI2
         K9iYO8M5a7Yo0Xrv4oG21c/HK1uQxa0rAWWpw+sC5mog3uNpREX0/4eGVs+ogUoO7fCW
         Fozg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=QbfiKfAyUXFktGOcYlgt/NqujmHycXN3z9b8lsDuhOY=;
        b=nwwU4CU1DtJ5dh/335tEONroLigrXWEgpOLgQemEHej4YjCO+UbxrDNIeJ8Tr2Gab7
         gkuAEauVXX6A4DwVEWZxFej4t99nZhbzgqQx1LxZnyXlzXf+uYfPTq+y1dCEOcpLW1a5
         +m5vXkH35fyIXtnWY0O7f/t3Do0cXdg9ukVyc7y1SdYTjPnes1eT4igHCEClifTrbEFl
         AUds/ZQkDflqZJAfnkI/4abtLfjvRWo8kp0mmKJS39ILqUKTpBVIXxIOWS704igp4+co
         WCxWcmH50uenAZNK2XyztUQb3jl3cU7lQYsO3QsUU7dqz/3WQIKvVu4j02VitUGHato1
         i8TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=1xNC6qDZodiSFg7JlfK3YwLAnqF5zCo2U+cAzewNOfaRzM6wCm80uyGZB3dNlHUxnA
         o0uVYBqwk+Ljl6e2J5+BuI7d7Lo5rZBWfhWYh72gjy1C7GcUqNJpH9nttNMNe3igtQ6+
         jpkPCvyLbSRCRJxChreqxaBjjjIYRZCkGk8Qn9CepYZoyh02WgQrj6CYO3FVkMhBZQl/
         nkPvsiKpqgZV+1NeBYjecO4b3S0rLk5v/jreygII0F7DDa461H/byfahnzG+PTBqkNrn
         Z2dCK21ExmUgBAO7xB4CPSR/C0IJMsXw3VkPVmRyfhADMbloLzBlztJUdJgZ1L/5ki3K
         GjcA==
X-Forwarded-Encrypted: i=1; AL+hErEcpJViUgOBx5JibdbOK+v3a+TC14LgJ5vv8Mw8lyhvOYPTvKFzqw3f3RKZX6++qRRDaP5P2VlBmRybMJBQjtMr@vger.kernel.org
X-Gm-Message-State: APuU4Z/jxTVCrpxZo2746NOX/d80b44Ajj8Va/b1xoACnYGu7UqjhbIB
	tVJzXa4Zv4UH8iKA+cTzm0XgqUNjZLOGfzLeE89Ze6xwE01fgDBGwWQ8K97CGhhbbNd7walpdTD
	YBfPTcK1nq2HKstx19+KjVNp9JS0unRAG9raT6jLuBfHmxvlI+AqVIWsbvsNXYEYOKRcscbjLj/
	hEjEVR5WXL2Vc60isulAWSFSIBJCErB5nztkAG/+t93ra4xlg=
X-Gm-Gg: AZFdTZe1206qvySoLslWTOmDu76chCEELWHW1FqveVTViyBZa+Mexww5yDe78Tf7Xnq
	J93O4URlymIUw6axjuv4Netbc5I8VvlF/uHNDBwM9F9MNsAcTPKsMQW14tGXWU8M6sVavFEvSGo
	RY/05VHbGNHBqBoL2k3Bm4yrCXDdTaoSWRQUHW9N8sVxauw4yqfE8zk3mOQw==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062450d50.156.1796280266904;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXw5JkJVxYMQw8
 YrbJhCAtuhfgp4wYoik1aFEyRmk71CzQhVlCF+R1NQDfaYBlTLiugbwjW7Xb24kaODDNuFLJk93
 P/cpiKBU99ri3LePh9KteAUggUPGJjOhBO+4XCxhUgwvpzyS3bffx6wnhs4xX5UOXtTpSNXz+Qv
 1BZHfbQpE5VarFGBgKYiWOlC7hWpFauhX/KWw7w/6bhUkmFSFG1lfg2Tjiu/vtKFLCKNpOx3JcT
 JgwmkPdWDFCgW0iTcQMO3aB2PmIv30m81rrdd1p33RFB1rkgt11OknVsGxC3xIJ7qJVD4pXymWT
 ywCbw2fID2q6sanjokdhWJOOTvn20K6iBPtHYnJT/FA/AZutd0X+8f66DM1eH68ob3iSM/3Ecew
 HySchXajt6MskqZzHiakYUwxS6rCwkwiUzQke/hdPNsQOVijJGYqszqv8AP57ihi99DV1ow1IEi
 IxOU6JlGkTatv31mtmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX+OHzACFWvCGK
 kQ+yCwBNlpRvDlzFauK9vmJQdndda9AsIFfitCdEcBaAw3qlvth8CsV5rWhTlpuKw8DdLrH/H3n
 5prhTY/JK2qCCZnSon21e4z5qaHQI1Y=
X-Proofpoint-ORIG-GUID: ttULeitCT3aYyyBTOFqarrJ-ZLEKodzY
X-Proofpoint-GUID: ttULeitCT3aYyyBTOFqarrJ-ZLEKodzY
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
