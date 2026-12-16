Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435930;
	b=yq+qTTLBGhQyrDSxMMRs98sI4BsHaAzXU5BdH3D+7T1GgkA1TVi/Jex9O0d0SN382F2j
	 Rz15RfpwWslLY6gLpjiwPTL1ZMAefi/JtQyp62Kwo/emfqwdcVEB9bORp/sgi4RGs+tnK
	 7gdevEEOh+6u67jS8rR7AyokoUfzA20uGwDmu12H7PgM/PG6ZpDVnV0BsWHt+8y1VS2WK
	 1D4Wr3jEj2GD5bObleWqVH0N89HnhDoohCPggpG/2SUr/isIjIQ/SLhrMEq9PupWMWi71
	 gGHYB9xXQRBlKum+NEdPHTNj5ig2N+Tv9lVW2EqZvK+hAOQaSTMqgPj1oi3u3BOrg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
	b=iGaZUoNIdNWZGWdheVQxSnsvo0yUhzXkoHelhySJ7WCvtgVsBZhMvttxmjACFmvKfw9e
	 mwLqz302A7w9csARh4SjAbTQFGUHEmsA/FflJjm0QQydhHnbwngW3uOjOQseCITAzcN5w
	 exoKbK5s61vvPuaQbtJEiiVR5ka8WqkF36Zc0biNzG+bSQtSEOSu/iQskuZ3qLmYWRVSl
	 jr9JO+Nm1/BO+kYkvFkTi0DJY4ZpJPWg/a5D0TkTesZF+w40vzpIaz4GgF1WSNQDguwIT
	 TnhIkNMcPx9ONdQm2g9Z875I1DgA4nkBncETWIrBTegaZI9VhUuB/f0K1PwPTtjI0VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25CD606A31D
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ePbfuX0J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxmkRPHc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb4uW102216
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=; b=ePbfuX0JICemw5o7
	TCyWGSDBgQXcl8KfQW2S9gttLDLFs8P5nfuBDLwvjfeCsDySOCrxFdIonLdZH/8A
	jYK4v/lTk1vzlOKl9kbRutz0SA2i5MWN+UpDmAmUGOfx+dgHqhr33Zilpy/GSsTH
	QN4bkiRJxXA/L/YxDby8DeSsccLK4YuClVFlkSsgX1ddz6a0Gh6pklOPB4XFSZZd
	N19TVDj2iD7bA9gPt+HV1+3cWIejy39lulz+wBfeJsIv1ZZJU4CJhLv6GUD2WOmm
	iVGXeAuyChPtkyDgHZVG18P/pQ5e/4LbrZd5zZz1WWhqHzwYtZ2YH/NF23P6qFwV
	VSKViQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscss3uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:45:28 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so4020391cf.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 07:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435928; x=1798040728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=ZxmkRPHc+IGyX4enGVhvG9T4sH1iAJM7WwAynx1qPRR77zmSOuGCpFDBUSCYacojF/
         IZiDLEEnwN4ON9EoflC3488aqlMAWDVVosz1On4PjGIr84N8LzXwdwWndDb+aldY3LHL
         3Mu7ZNNe5JSpNTkbUQDb5rwKqzv37P+enPww7je7iLaaRAo9zaoYvc0crz3oIOdoU2nd
         EpACdqDhL7kmOaq9rEmxUTvW/Gaj5c5piPyL+KSyAmQ9NK3neDOuQchG83EkoUGLzLst
         tkAOsrirnh0QsUFy3V3U2NhB4Vx/xVjEefMIGJoIqGJpmbzpy17hPr8k2RoqRj8fwgyM
         Jf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435928; x=1798040728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25t+kmGo6XYtltQ0rVmWBh71O1h0dXV/Vj4FeWbPvZA=;
        b=XTUQwFiu4sM59GJY9Z9CsHNGqr/MZ7ROFKHP/ITcv90N9KOSrsUi4cUnCYUXGkwAzD
         dprs3RbY9b06Fodd52/mVdSXoYG2YvzKQ6CdqL4q7JWB6++QBoM5na6UUslgJzTv0VUt
         /ACyRuhQuamDHyKEDMiiEeDIWBjudtyK9fLidI3xNBuSFpqSUDF+CxI6B24lQfCCepx4
         uT6AYgL8ypYLgrzh9gxmi1xIZjwMkTwlu4KuNEWpNRRe7RvKlfGSwEqBdF8czssV8wrZ
         Ot8788tzkpycIrMa2sG97k2p5VPE2QUCj8tBg6+yB4e5+XL0M3JJY/1xcyhXsRkDoOiX
         lUsw==
X-Forwarded-Encrypted: i=1; AL+hErGRkvocAZypaDJ8rrjRkgBHEv9B3hNbNXpO5X257Z3Ip+6tVYxLWdtYT9NCbmjCi1YykSXJe1rQJcl7brR6yP/a@vger.kernel.org
X-Gm-Message-State: AB4q+uEtVH+CJr0xji6puD5N/9brvIzQ8MVDmG9dW4k1kq78pYmYis8R
	OFUAi1HV/W/D+wFoKz0RRi0N78wKwKfj3oxPqIJOSbEKdYtJG/P+pzWg361IApCtSSJhLAOAdGt
	sYoH5or7bh9AIUCp3ZLMz7qW3nfFWUyRuS/IrhqZ166wZzL1oCcPfq7IMU/LwKWpkxJbgz9SU
X-Gm-Gg: AZFdTZccuGTeJdPboR1mNUmFW5v99AwT+k7gsvRBinEMe3h4W+NqGW7TZ3MHZs3Y7Av
	+w/Pzs2WY9cMxZKDrxY58qMrCiZUsUAPa53OkcpZ6ShP7Z8meyTLhO0c+sk1W+aQuWsfFPDsSYX
	Ks2gbsBjz/CCKpkd/pTCkTzR08LsBwfJk3bSKc9wAXCfdJkAhDaguOwWhxEkg7BkOBv/E8cKEMy
	8+HLspLwtUG5F2cOEzUPjPozYTRnvmJngSICrajuA2PplkotUtXlhIvfEaLDr5kErYO0nOUzXc2
	0Es3k9sXoZy2MR2OH/slkkUjMIzSRYgHTJSzjFmMLoIwhi7Veow8vi25+0mkSPk2+2BLqgQWXSu
	JgjEJwYMVg4kfW/HY5st3rF64tyduHjn66FuXdeh1YgHB/9TTN4xrDAoNX+Sl4P7OL/L2YTYJJT
	+torA6Qw==
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54342521cf.4.1797435927905;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
X-Received: by 2002:a05:622a:1004:b0:560:30fa:e3d2 with SMTP id d75a77b69052e-5603de0bef1mr54341621cf.4.1797435927285;
        Wed, 16 Dec 2026 07:45:27 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3da2sm90606766b.66.2026.12.16.07.45.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:45:26 -0800 (PST)
Message-ID: <750678c9-2600-428c-9905-754c5eaad70d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:45:23 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink edge
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22b218 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=0lX10UMfl8eVD4Y3y80A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: by_v2mDaYQaXcoTBpFwwt8UNP61zjZTY
X-Proofpoint-ORIG-GUID: by_v2mDaYQaXcoTBpFwwt8UNP61zjZTY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXw2qFrqC0dYlf
 LB/epidzB5nr28CGun9Aqu3sZROmivqFWTT4z66NqOGSRwitPYdTgXTXRgX/+QNSrJiJeAFbXXk
 nnY4L/FBBYKje6apx22xoZppuAOwynUWPEvXtAlwYM2JY4QvXrPthbePUMAeH1qurte7hqAjj8M
 LDX8HlgfVXKOU3Jr4VLxtKxkQYNryv1D6zVqB11VrfLNuWNohUa3kLQc7BSoHiOQcCUPOy72Jv8
 /9ZC9pgPWDybvOjDf+IJl1NshhMGA7an1f1+SiMB1q7g9JuX++dWfEZ7nFefmdvMkDGnw18gFG9
 iRPO1sYZU717Po04iOqH6b8rHdtNJd6Lto1vPU67IWx+pMKAt+i8iiCYaG7+9TuDlf/zuh2clPk
 Dt+Oz+OEcahlI3LWVw7jq+H30BTqpxfPCo2x40YvnDlAfh6dfyXdzDx7A9CDqkJMwXUZd3CW6cl
 yuJuWT2G+9E7YZ75iQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfX0vRm8+BBp4UE
 JujZvkkM2sYRNrOtmTCcjd60SkWR3I22Hu/+EC/Q3K+ZDdINLt4vRt0tTf/Ud//Eae0diWUxaO2
 Rl91b009M8F0sW6NGa58ykA3diUUEr8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062

On 12/7/26 11:35 AM, Anvesh Jain P wrote:
> Add a helper that registers a GLink subdevice from a named child node,
> while keeping the existing glink-edge lookup unchanged. This allows a
> remoteproc to register an additional GLink edge alongside the default and
> have both edges follow the normal subdevice lifecycle, including cleanup
> on probe failure and removal.
> 
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---

Sashiko has good feedback (the second comment)

https://sashiko.dev/#/patchset/20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4%40oss.qualcomm.com

Konrad
